From: "ToppDev" <ToppDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: missing /etc/wpa_supplicant.conf
Date: Fri, 12 Apr 2024 18:28:22 +0000
Message-ID: <299466.c2052261265@nixpkgs.nixlore.dev>
In-Reply-To: <299466@nixpkgs.nixlore.dev>
References: <299466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299466#issuecomment-2052261265
X-GitHub-Login: ToppDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do
```
systemd.services.wpa_supplicant.preStart = "touch /etc/wpa_supplicant.conf";
```
