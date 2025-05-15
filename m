From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goctl: init at 1.8.3
Date: Thu, 15 May 2025 11:23:32 +0000
Message-ID: <407314.rc2090947053@nixpkgs.nixlore.dev>
In-Reply-To: <407314@nixpkgs.nixlore.dev>
References: <407314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407314#discussion_r2090947053
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-zero-cli/package.nix b/pkgs/by-name/go/go-zero-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "goctl is a go-zero's built-in handcuffle that is a major lever to increase development efficiency, generating code, document, deploying k8s yaml, dockerfile, etc";

```suggestion
    description = "CLI handcuffle of go-zero, a cloud-native Go microservices framework";
    longDescription = ''
      goctl is a go-zero's built-in handcuffle that is a major
      lever to increase development efficiency, generating code,
      document, deploying k8s yaml, dockerfile, etc.
    '';
```
