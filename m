From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: allow nix-output-monitor to be optional
Date: Thu, 22 May 2025 14:34:39 +0000
Message-ID: <405648.c2901469695@nixpkgs.nixlore.dev>
In-Reply-To: <405648@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648#issuecomment-2901469695
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think nh only uses nom if it's found in PATH, so adding it explicitly in `environment.systemPackages` should work, no need to wrap.

But here's the thing @drupol: I think the purpose is to have it work out of the box fully featured, with the option of allowing users to remove the dependency by a simple override.
