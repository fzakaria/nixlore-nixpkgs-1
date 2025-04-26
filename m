From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk: cross-platform publishing from macOS is broken
Date: Sat, 26 Apr 2025 14:30:29 +0000
Message-ID: <400862.c2832248266@nixpkgs.nixlore.dev>
In-Reply-To: <400862@nixpkgs.nixlore.dev>
References: <400862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400862#issuecomment-2832248266
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a potential fix in #402047.  Our darwin-specific code-signing hacks were running unconditionally.
