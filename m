From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.3.1 -> 7.4.0
Date: Tue, 12 Nov 2024 17:31:43 +0000
Message-ID: <355457.rc1838512116@nixpkgs.nixlore.dev>
In-Reply-To: <355457.patch.04adc05ffea7@nixpkgs.nixlore.dev>
References: <355457@nixpkgs.nixlore.dev> <355457.patch.04adc05ffea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355457#discussion_r1838512116
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -244,14 +244,14 @@ let
> [...]
> -          "sha256-II5R2YjaIejcO4Topdcz1H268eplYsYrW2oLJHKEkYw="
> +          "sha256-yKy6IBIkjvN413kFMgkWCH3jAgF5AdpxrVnQyhgfWPA="
>          else if stdenv.hostPlatform.system == "aarch64-linux" then
> -          "sha256-n8RMKf8OxJsEkcxLe7xZgMu9RyeU58NESFF9F0nLNC4="
> +          "sha256-NW/JMVC7k2jBW+d8syMl9L5tDB7SQENJtlMFjAKascI="
>          else if stdenv.hostPlatform.system == "aarch64-darwin" then
> -          "sha256-E6j31Sl+aGs6+Xdx+c0Xi6ryfYZ/ms5/HzIyc3QpMHY="
> +          lib.fakeHash

```suggestion
          "sha256-QVk0Qr86U350oLJ5P50SE6CUYqn5XEqgGCXVf+89wVY="
```
