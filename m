From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 10:00:57 +0000
Message-ID: <351392.rc1818027941@nixpkgs.nixlore.dev>
In-Reply-To: <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818027941
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  # Tests need a display to run
> +  doCheck = false;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

`with lib;` is discouraged #208242
