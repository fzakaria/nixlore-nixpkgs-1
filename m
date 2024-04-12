From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: missing /etc/wpa_supplicant.conf
Date: Fri, 12 Apr 2024 18:35:03 +0000
Message-ID: <299466.c2052270019@nixpkgs.nixlore.dev>
In-Reply-To: <299466@nixpkgs.nixlore.dev>
References: <299466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299466#issuecomment-2052270019
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd.services.wpa_supplicant.preStart = "touch /etc/wpa_supplicant.conf";

That probably wouldn't work due to permissions.

EDIT: wpa_supplicant is still running as root, so it should work.
