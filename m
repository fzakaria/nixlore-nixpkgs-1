From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:39:16 +0000
Message-ID: <355785.rc1841994520@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2435713058@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2435713058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1841994520
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh

General note on the start-up script: if it at all makes sense for a user to run PV standalone, without using the NixOS module, then perhaps this script should be `script` in the systemd service definition. If the script is essential to running PV at all, disregard.
