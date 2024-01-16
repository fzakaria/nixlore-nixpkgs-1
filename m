From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 16 Jan 2024 18:50:40 +0000
Message-ID: <275539.c1894327465@nixpkgs.nixlore.dev>
In-Reply-To: <275539@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#issuecomment-1894327465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this has a bug that needs to be addressed. Without doing anything, all PRs to master would start failing CI in like 1 day once nixos-unstable updates. I opened this PR to prevent this: https://github.com/NixOS/nixpkgs/pull/281374

Here's a follow up to fix the bug and improve CI to prevent this in the future: https://github.com/NixOS/nixpkgs/pull/281390
