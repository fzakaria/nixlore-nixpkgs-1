From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Tue, 31 Dec 2024 15:13:16 +0000
Message-ID: <367466.rc1900157718@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900157718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Restate is a platform for developing distributed fault-tolerant applications.";
> +    homepage = "https://restate.dev";
> +    mainProgram = "restate";

```suggestion
    homepage = "https://restate.dev";
    changelog = "https://github.com/restatedev/restate/releases/tag/v${version}";
    mainProgram = "restate";
```
