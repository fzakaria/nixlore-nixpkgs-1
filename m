From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] nixos/release: drop i686-linux support
Date: Mon, 01 Jan 2024 07:49:58 +0000
Message-ID: <266164.c1873208851@nixpkgs.nixlore.dev>
In-Reply-To: <266164@nixpkgs.nixlore.dev>
References: <266164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266164#issuecomment-1873208851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think we need some kind of wider feedback from community before proceeding with reducing i686 builds?  I'm interested in this, because I believe it would noticeably ease burden on our build infra (especially the NixOS tests seem like a bad tradeoff for i686).
