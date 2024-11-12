From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.3.1 -> 7.4.0
Date: Tue, 12 Nov 2024 16:12:47 +0000
Message-ID: <355457.rc1838381468@nixpkgs.nixlore.dev>
In-Reply-To: <355457.patch.04adc05ffea7@nixpkgs.nixlore.dev>
References: <355457@nixpkgs.nixlore.dev> <355457.patch.04adc05ffea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355457#discussion_r1838381468
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -244,14 +244,14 @@ let
> [...]
> +          "sha256-NW/JMVC7k2jBW+d8syMl9L5tDB7SQENJtlMFjAKascI="
>          else if stdenv.hostPlatform.system == "aarch64-darwin" then
> -          "sha256-E6j31Sl+aGs6+Xdx+c0Xi6ryfYZ/ms5/HzIyc3QpMHY="
> +          lib.fakeHash
>          else
>            # x86_64-darwin
> -          "sha256-VVuNGY4+SFDhcv9iEo8JToYPzqk9NQCrYlLhhae89MM=";
> +          lib.fakeHash;

```suggestion
          "sha256-VDrqS9YByYxboF6AcjAR0BRZa5ioGgX1pjx09zPfWTE=";
```
