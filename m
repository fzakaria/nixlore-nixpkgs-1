From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Thu, 27 Feb 2025 04:00:52 +0000
Message-ID: <385259.c2686798064@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2686798064
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on that one.  It seems that `crossgen2` is linked against the native aot libs from the bootstrap packages, which aren't patched.

I might ask upstream if this is intended, because at the very least it's confusing.

We could probably work around it by disabling AOT in stage0.  stage1 would be fine.
