From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd credentials not working for multiple keys like private and preshaed key
Date: Sun, 15 Dec 2024 18:20:08 +0000
Message-ID: <365402.c2543989011@nixpkgs.nixlore.dev>
In-Reply-To: <365402@nixpkgs.nixlore.dev>
References: <365402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365402#issuecomment-2543989011
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you test the changes from #365407? For example by specifying

```nix
imports = [
  ./path/to/updated-module.nix
];

disabledModules = [
  "services/networking/wireguard-networkd.nix"
];
```
