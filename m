From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Fri, 15 Nov 2024 23:29:52 +0000
Message-ID: <356310.rc1844660951@nixpkgs.nixlore.dev>
In-Reply-To: <356310.patch.66e0880262af@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev> <356310.patch.66e0880262af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#discussion_r1844660951
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scooter/package.nix b/pkgs/by-name/sc/scooter/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoHash = "sha256-GY52JN07igDJVuKXR9iIqNj1obhPs70dOmU1wGy8ZrI";
> +
> +  meta = with lib; {
> +    description = "Interactive find and replace in the terminal";
> +    homepage = "https://github.com/thomasschafer/scooter";
> +    changelog = "https://github.com/thomasschafer/scooter/commits/v${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ felixzieger ];

```suggestion
    maintainers = with lib.maintainers; [ felixzieger ];
```
See https://github.com/NixOS/nixpkgs/issues/208242 https://github.com/NixOS/nixpkgs/pull/293767
