From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-winrm: fix build, updated all dependencies, fixes StringIO issue
Date: Sat, 05 Oct 2024 14:39:07 +0000
Message-ID: <345974.c2395079496@nixpkgs.nixlore.dev>
In-Reply-To: <345974@nixpkgs.nixlore.dev>
References: <345974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345974#issuecomment-2395079496
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SanderShark can you fix please:
```
pkgs/tools/security/evil-winrm/Gemfile.lock:
	Wrong line endings or new final newline
pkgs/tools/security/evil-winrm/gemset.nix:
	Wrong line endings or new final newline
```
