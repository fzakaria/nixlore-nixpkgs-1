From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 01:44:14 +0000
Message-ID: <312972.rc1606159087@nixpkgs.nixlore.dev>
In-Reply-To: <312972.patch.554314fea549@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev> <312972.patch.554314fea549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#discussion_r1606159087
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cargoHash = "sha256-+i+Y3MgCBVN3REmPwAjm2SiF9FJ0i05czmPKB8JtAFM=";
> +
> +  RUSTC_BOOTSTRAP = true;
> +
> +  nativeBuildInputs = [ hvm ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
#208242
