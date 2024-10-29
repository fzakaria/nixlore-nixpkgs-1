From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecsk: init at 0.9.3
Date: Tue, 29 Oct 2024 07:35:10 +0000
Message-ID: <351894.rc1820264295@nixpkgs.nixlore.dev>
In-Reply-To: <351894.patch.bca5688b013f@nixpkgs.nixlore.dev>
References: <351894@nixpkgs.nixlore.dev> <351894.patch.bca5688b013f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351894#discussion_r1820264295
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecsk/package.nix b/pkgs/by-name/ec/ecsk/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  vendorHash = "sha256-Eyqpc7GyG/7u/I4tStADQikxcbIatjeAJN9wUDgzdFY=";
> +
> +  buildPhase = ''
> +    go build -o $out/bin/ecsk ./cmd/ecsk
> +  '';

```suggestion
  subPackages = [ "cmd/esck" ];
```

Just guessing.
