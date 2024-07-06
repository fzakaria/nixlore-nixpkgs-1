From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php84: init at 8.4.0alpha1
Date: Sat, 06 Jul 2024 21:23:17 +0000
Message-ID: <324831.c2211973099@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831#issuecomment-2211973099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as before, `nix-build -A nixosTests.php84`.
Problematic drv is `/nix/store/7ffc7sn72bx27nqni94rblyz1ihfvgsr-php-apcu-5.1.23.drv`.

Reproducible on three distinct builders.
