From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/MODULENAME: networking.dhcpcd.extraConfig
Date: Sun, 16 Feb 2025 18:28:45 +0000
Message-ID: <382424.c2661559133@nixpkgs.nixlore.dev>
In-Reply-To: <382424@nixpkgs.nixlore.dev>
References: <382424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382424#issuecomment-2661559133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

module:   networking.dhcpcd.enable = true;  is broken 
service doesn't exists
```
[kcynk@77a5a1:~]$ sudo systemctl status dhcpcd.service
Unit dhcpcd.service could not be found.
```

package dhcpcd is not recognized in shell also

workaround add dhcpcd to environment.systemPackages but  networking.dhcpcd.extraConfig is still broken
