From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encore: init at version 1.39.0
Date: Fri, 19 Jul 2024 23:49:36 +0000
Message-ID: <328519.rc1685151282@nixpkgs.nixlore.dev>
In-Reply-To: <328519.rc1685107400@nixpkgs.nixlore.dev>
References: <328519@nixpkgs.nixlore.dev> <328519.rc1685107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328519#discussion_r1685151282
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encore/package.nix b/pkgs/by-name/en/encore/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-71vzo52vV4VilBnLZxIWDKIY08rfTavMZ57qgi4pip8=";
> +  };
> +
> +  doCheck = true;
> +
> +  subPackages =
> +    [ "cli/cmd/encore" "cli/cmd/git-remote-encore" "cli/cmd/tsbundler-encore" ];

@afh I'm currently trying to build `tsparser-encore` too but it seems that it may take me some time

Here's my current progress

![image](https://github.com/user-attachments/assets/8b749e87-6f4b-40f6-a230-c79bb70b6961)

I have a problem trying to get the correct hashes

![image](https://github.com/user-attachments/assets/a403c891-8eea-46e9-956e-36376659474a)

nix keeps complaining about it
