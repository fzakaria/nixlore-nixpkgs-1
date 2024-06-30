From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.18.19 -> 0.18.20
Date: Sun, 30 Jun 2024 10:12:50 +0000
Message-ID: <322806.c2198507632@nixpkgs.nixlore.dev>
In-Reply-To: <322806@nixpkgs.nixlore.dev>
References: <322806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322806#issuecomment-2198507632
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, this breaks shell-completion for zsh:

https://github.com/eza-community/eza/issues/1038
fix: https://github.com/eza-community/eza/pull/1037

Nixpkgs pr to add the patch: https://github.com/NixOS/nixpkgs/pull/323555
