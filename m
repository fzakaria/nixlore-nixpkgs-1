From: "jl178" <jl178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: init at 0.209.1
Date: Sat, 25 Nov 2023 20:34:32 +0000
Message-ID: <269630.rc1405224702@nixpkgs.nixlore.dev>
In-Reply-To: <269630.rc1405179113@nixpkgs.nixlore.dev>
References: <269630@nixpkgs.nixlore.dev> <269630.rc1405179113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269630#discussion_r1405224702
X-GitHub-Login: jl178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +, unzip
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "databricks-cli";
> +  version = "0.209.1";
> +
> +  src = {

I suppose I could - I guess I am not sure what the benefit would be, in this case? The CLI is [packaged as a dependency free executable](https://github.com/databricks/cli/blob/main/README.md?plain=1#L13), so I don't see any issue with building from the releases they offer. If there are particular benefits or practices in nixpkgs that favor building from source, I'd be interested to hear about them.

I'm open to the idea of changing the package if it makes sense. Your advice would be helpful here! Especially since I'm still getting the hang of contributing.
