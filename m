From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/icingaweb2: icingacli misses class ipl\I18n\GettextTranslator
Date: Mon, 10 Feb 2025 11:02:38 +0000
Message-ID: <380864.c2647649400@nixpkgs.nixlore.dev>
In-Reply-To: <380864@nixpkgs.nixlore.dev>
References: <380864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380864#issuecomment-2647649400
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to workaround it like this: `environment.etc."icingaweb2/setup.token".text = "C43vIb0lKizs4Hqz";`
