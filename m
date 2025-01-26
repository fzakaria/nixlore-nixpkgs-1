From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 26 Jan 2025 21:47:56 +0000
Message-ID: <376969.rc1929879029@nixpkgs.nixlore.dev>
In-Reply-To: <376969.patch.cd243f587417@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.patch.cd243f587417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1929879029
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nps";
> +  version = "0.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "OleMussmann";
> +    repo = pname;
> +    tag = "v" + version;

```suggestion
    tag = "v${version}";
```
