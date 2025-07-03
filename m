From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backrest: SSH executable not found when adding a repo
Date: Thu, 03 Jul 2025 22:04:18 +0000
Message-ID: <422004.c3033802484@nixpkgs.nixlore.dev>
In-Reply-To: <422004@nixpkgs.nixlore.dev>
References: <422004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422004#issuecomment-3033802484
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > otherwise it downloads its own version at runtime, in which case wrapping restic with openssh will not solve this.
> 
> That behavior should be patched out in Nixpkgs.

I agree, pushed a PR https://github.com/NixOS/nixpkgs/pull/422233. It's only tangential to this issue, so let's discuss there.
