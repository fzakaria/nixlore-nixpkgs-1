From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relnotes: init at 0.1.2
Date: Wed, 19 Jun 2024 17:15:52 +0000
Message-ID: <277438.rc1646531060@nixpkgs.nixlore.dev>
In-Reply-To: <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
References: <277438@nixpkgs.nixlore.dev> <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277438#discussion_r1646531060
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relnotes/package.nix b/pkgs/by-name/re/relnotes/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "Automatic GitHub Release Notes";
> +    homepage = "https://github.com/EmbarkStudios/relnotes";
> +    changelog = "https://github.com/EmbarkStudios/relnotes/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ david-r-cox ];
> +    mainProgram = "relnotes";
> +  };

```suggestion
  meta = {
    description = "Automatic GitHub Release Notes";
    homepage = "https://github.com/EmbarkStudios/relnotes";
    changelog = "https://github.com/EmbarkStudios/relnotes/blob/${src.rev}/CHANGELOG.md";
    license = with lib.licenses; [ asl20 mit ];
    maintainers = with lib.maintainers; [ david-r-cox ];
    mainProgram = "relnotes";
  };
```
