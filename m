From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16 -> 1.18.1
Date: Sat, 26 Jul 2025 17:28:49 +0000
Message-ID: <340373.c3122173611@nixpkgs.nixlore.dev>
In-Reply-To: <340373@nixpkgs.nixlore.dev>
References: <340373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340373#issuecomment-3122173611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke darwin stdenvs:
https://hydra.nixos.org/eval/1817155
