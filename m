From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: allow kernel without MODULES support
Date: Wed, 18 Jun 2025 19:22:03 +0000
Message-ID: <411792.c2985444300@nixpkgs.nixlore.dev>
In-Reply-To: <411792@nixpkgs.nixlore.dev>
References: <411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411792#issuecomment-2985444300
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not happy with the isSet approach. Because you can also set it to no depending on how you generate the config.

Huh? `isSet "MODULES -> isYes "MODULES"` will return false if it is set and set to no. The meaning of it is to just ensure that it returns true if `isSet "MODULES"` is false.
