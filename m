From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: missing portals if autologin enabled
Date: Sun, 15 Jun 2025 12:26:52 +0000
Message-ID: <411781.c2973759590@nixpkgs.nixlore.dev>
In-Reply-To: <411781@nixpkgs.nixlore.dev>
References: <411781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411781#issuecomment-2973759590
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the portal start if you add the following to your NixOS Configuration file?

```nix
{
  environment.variables.XDG_CURRENT_DESKTOP = "COSMIC";
}
```
