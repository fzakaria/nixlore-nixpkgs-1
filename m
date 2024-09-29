From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Sun, 29 Sep 2024 22:45:19 +0000
Message-ID: <319403.rc1780195262@nixpkgs.nixlore.dev>
In-Reply-To: <319403.patch.534c3e67c1f8@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.patch.534c3e67c1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1780195262
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    };
> +    "x86_64-darwin" = {
> +      id = "osx-x64";
> +      hash = "sha256-cdNdV1fVPkz6B7vtKZiPsLQGqnIiDtYa9KTcwSkjdJg=";
> +    };
> +    "aarch64-darwin" = {
> +      id = "osx-arm64";
> +      hash = "sha256-cdNdV1fVPkz6B7vtKZiPsLQGqnIiDtYa9KTcwSkjdJg=";

```suggestion
      hash = "sha256-Z1dq2t/HBQulbPF23ZCihOrcZHMpTXEQ6yXKORZaFPk=";
```

Accidental duplicate of x86_64-darwin
