From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: allow kernel without MODULES support
Date: Thu, 12 Jun 2025 15:29:59 +0000
Message-ID: <411792.c2967308001@nixpkgs.nixlore.dev>
In-Reply-To: <411792@nixpkgs.nixlore.dev>
References: <411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411792#issuecomment-2967308001
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco what do you thing about making config not optional/only optionally if you set the allow ifd flag? I really think that punishing the whole of NixOS for a questionable package is kinda unhelpful
