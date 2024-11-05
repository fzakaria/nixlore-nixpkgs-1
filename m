From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: init at 0.8.2
Date: Tue, 05 Nov 2024 15:10:19 +0000
Message-ID: <353564.rc1829528393@nixpkgs.nixlore.dev>
In-Reply-To: <353564.patch.1fd2711b2dcb@nixpkgs.nixlore.dev>
References: <353564@nixpkgs.nixlore.dev> <353564.patch.1fd2711b2dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353564#discussion_r1829528393
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cargo tool for working with VEX V5 Rust projects";
> +    mainProgram = "cargo-v5";
> +    homepage = "https://github.com/vexide/cargo-v5";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ max-niederman ];
> +  };

```suggestion
  meta = {
    description = "Cargo tool for working with VEX V5 Rust projects";
    mainProgram = "cargo-v5";
    homepage = "https://github.com/vexide/cargo-v5";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ max-niederman ];
  };
```
