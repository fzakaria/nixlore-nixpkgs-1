From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-instance-selector: init at 3.1.1
Date: Fri, 09 May 2025 16:23:32 +0000
Message-ID: <405319.rc2082027493@nixpkgs.nixlore.dev>
In-Reply-To: <405319.patch.53d9e997d491@nixpkgs.nixlore.dev>
References: <405319@nixpkgs.nixlore.dev> <405319.patch.53d9e997d491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405319#discussion_r2082027493
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ec2-instance-selector/package.nix b/pkgs/by-name/ec/ec2-instance-selector/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/${pname}
> +  '';
> +
> +  meta = {
> +    description = "A CLI tool and go library which recommends instance types based on resource criteria like vcpus and memory";

```suggestion
    description = "Recommends instance types based on resource criteria like vcpus and memory";
```
