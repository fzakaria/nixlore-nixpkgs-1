From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Tue, 21 Jan 2025 20:41:13 +0000
Message-ID: <370162.rc1924338117@nixpkgs.nixlore.dev>
In-Reply-To: <370162.rc1921072557@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.rc1921072557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1924338117
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "hcp";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;
> +    rev = "v${version}";

`repo = pname;` did feel a bit awkward to me but it was suggested by another reviewer. Thanks for clearing it up with the linked issue.
