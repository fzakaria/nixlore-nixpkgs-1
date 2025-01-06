From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Mon, 06 Jan 2025 16:26:17 +0000
Message-ID: <370390.rc1904363907@nixpkgs.nixlore.dev>
In-Reply-To: <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1904363907
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        sed -i "s|/usr/bin/env|${coreutils}/bin/env|g" $g
> +      fi
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Cross-platform, C implementation of the IETF QUIC protocol, exposed to C, C++, C# and Rust. ";
> +    homepage = "https://github.com/microsoft/msquic";

```suggestion
    homepage = "https://github.com/microsoft/msquic";
    changelog = "https://github.com/microsoft/msquic/releases/tag/v${version}";
```
