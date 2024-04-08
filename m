From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 09:32:29 +0000
Message-ID: <302488.rc1555518949@nixpkgs.nixlore.dev>
In-Reply-To: <302488.patch.b3d5ac6dfa27@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.patch.b3d5ac6dfa27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555518949
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-cli/package.nix b/pkgs/by-name/kc/kcl-cli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with lib; {
> +    description = "A command line interface for KCL programming language";
> +    homepage = "https://github.com/kcl-lang/cli";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ peefy ];
> +    mainProgram = "cli";
> +  };
> +}

```suggestion
})
```
