From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDENetwork-Filesharing does not work as expected, share tab added but never loads
Date: Sun, 10 Nov 2024 15:57:48 +0000
Message-ID: <355008.c2466788089@nixpkgs.nixlore.dev>
In-Reply-To: <355008@nixpkgs.nixlore.dev>
References: <355008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355008#issuecomment-2466788089
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh also i meant to mention that i have not yet installed https://github.com/NixOS/nixos-hardware/tree/master/framework

Related issues are:

#290515 
#24913

I see in https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/kde/gear/kdenetwork-filesharing/default.nix#L6 that there is a comment:

```
  # We can't actually install samba via PackageKit, so let's not confuse users any more than we have to
  extraCmakeFlags = ["-DSAMBA_INSTALL=OFF"];
```

unfortunately for *this* user i remain confused even after reading this comment :joy:

Does it mean that if i install samba and/or do something here - https://nixos.wiki/wiki/Samba - that it will start working?

Would be very nice if what exactly should be done were somehow exposed after install on the share tab, or in a message during install, and/or on the package documentation.
