From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: fix: make patched bash a native binary
Date: Mon, 20 Nov 2023 01:13:11 +0000
Message-ID: <268614.rc1398549379@nixpkgs.nixlore.dev>
In-Reply-To: <268614.patch.dd8544921170@nixpkgs.nixlore.dev>
References: <268614@nixpkgs.nixlore.dev> <268614.patch.dd8544921170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268614#discussion_r1398549379
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_6/default.nix
> @@ -140,6 +141,17 @@ let
>      '';
>    };
>  
> +  # Sript-based interpreters in shebangs aren't guaranteed to work,

```suggestion
  # Script-based interpreters in shebangs aren't guaranteed to work,
```
