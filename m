From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-hashpb: init at 0.3.1
Date: Fri, 06 Dec 2024 11:50:09 +0000
Message-ID: <331450.rc1873182757@nixpkgs.nixlore.dev>
In-Reply-To: <331450.patch.b64185b20e37@nixpkgs.nixlore.dev>
References: <331450@nixpkgs.nixlore.dev> <331450.patch.b64185b20e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331450#discussion_r1873182757
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix b/pkgs/by-name/pr/protoc-gen-go-hashpb/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildGoModule rec {
> +  pname = "protoc-gen-go-hashpb";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cerbos";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
  src = fetchFromGitHub {
    owner = "cerbos";
    repo = "protoc-gen-go-hashpb";
    tag = "v${version}";
```
#277994
