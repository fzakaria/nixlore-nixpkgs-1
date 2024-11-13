From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legends-of-equestria: init at 2024.05.01
Date: Wed, 13 Nov 2024 09:15:03 +0000
Message-ID: <296316.rc1839804365@nixpkgs.nixlore.dev>
In-Reply-To: <296316.patch.add9b9454827@nixpkgs.nixlore.dev>
References: <296316@nixpkgs.nixlore.dev> <296316.patch.add9b9454827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296316#discussion_r1839804365
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = {
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +    mainProgram = "LoE";
> +    homepage = "https://www.legendsofequestria.com";
> +    description = "a free-to-play MMORPG";

```suggestion
    description = "Free-to-play MMORPG";
```
