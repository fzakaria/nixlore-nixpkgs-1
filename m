From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Tue, 24 Sep 2024 03:04:12 +0000
Message-ID: <341239.rc1772495771@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.992670d21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1772495771
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    rev = version;
> +    hash = "sha256-d4A26p1hmkYEZ+h6kRbHHr4QmAc3PMe3qYdkeKIRGkU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    installShellFiles

```suggestion
    installShellFiles
    autoPatchelfHook
```
