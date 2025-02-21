From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Fri, 21 Feb 2025 14:14:57 +0000
Message-ID: <383897.rc1965542909@nixpkgs.nixlore.dev>
In-Reply-To: <383897.patch.415f5645e2d9@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.patch.415f5645e2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r1965542909
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haven/package.nix b/pkgs/by-name/ha/haven/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "High Availability Vault for Events on Nostr";
> +    homepage = "https://github.com/bitvora/haven";
> +    changelog = "https://github.com/bitvora/haven/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ felixzieger ];
> +    mainProgram = "haven";
> +  };

```suggestion
  meta = {
    description = "High Availability Vault for Events on Nostr";
    homepage = "https://github.com/bitvora/haven";
    changelog = "https://github.com/bitvora/haven/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ felixzieger ];
    mainProgram = "haven";
  };
```
