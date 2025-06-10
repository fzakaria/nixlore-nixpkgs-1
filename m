From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: allow kernel without MODULES support
Date: Tue, 10 Jun 2025 19:20:34 +0000
Message-ID: <411792.c2960351874@nixpkgs.nixlore.dev>
In-Reply-To: <411792@nixpkgs.nixlore.dev>
References: <411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411792#issuecomment-2960351874
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not happy with the isSet approach. Because you can also set it to no depending on how you generate the config. 
(I currently have it from a manualConfig which generates the config and configfile manual without ifd)
