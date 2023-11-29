From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:50:41 +0000
Message-ID: <271023.rc1409959063@nixpkgs.nixlore.dev>
In-Reply-To: <271023.r1756342465@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.r1756342465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409959063
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/Frewacom/pywalfox-native";
> +      description = "Native app used alongside the Pywalfox addon.";
> +      longDescription = ''
> +        The native messaging host for the Firefox & Thunderbird addon Pywalfox.
> +        (https://github.com/Frewacom/pywalfox)
> +      '';

```suggestion
```

Redundant and therefore unneeded
