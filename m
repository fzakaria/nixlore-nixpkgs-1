From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-bin: 135.0-1 -> 136.0-2
Date: Thu, 06 Mar 2025 19:18:02 +0000
Message-ID: <387662.rc1983925203@nixpkgs.nixlore.dev>
In-Reply-To: <387662.patch.b7c288a8cb12@nixpkgs.nixlore.dev>
References: <387662@nixpkgs.nixlore.dev> <387662.patch.b7c288a8cb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387662#discussion_r1983925203
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
> +    hash =
> +      {
> +        i686-linux = "sha256-VRY6OY3nBTfwrdoRF8zBjSfwrxCM9SnmjUvAXhLbGSY=";
> +        x86_64-linux = "sha256-KjOES7AjoObZ0EPjTFAVafm++8MsxtEs1FgViLsR/hc=";
> +        aarch64-linux = "sha256-vUW+eEabJ3Gp0ov/9ms/KyLzwHOCKozpR/CdZGaxA0I=";
> +      }
> +      .${stdenv.hostPlatform.system};

```suggestion
      .${stdenv.hostPlatform.system} or throwSystem;
```
