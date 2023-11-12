From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktx-tools: init at 4.3.2
Date: Sun, 12 Nov 2023 21:31:09 +0000
Message-ID: <267009.rc1390486227@nixpkgs.nixlore.dev>
In-Reply-To: <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
References: <267009@nixpkgs.nixlore.dev> <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267009#discussion_r1390486227
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktx-tools/package.nix b/pkgs/by-name/kt/ktx-tools/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "ktx-tools";
> +  version = "4.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "KTX-Software";
> +    rev = "v${version}";
> +    sha256 = "sha256-P44N2ff+3xBwQ3waAIY2c6uANZC4hSdQdSAzyNaBGbs=";

```suggestion
    hash = "sha256-P44N2ff+3xBwQ3waAIY2c6uANZC4hSdQdSAzyNaBGbs=";
```
The string already describes the algorithm
