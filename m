From: "paulsmith" <paulsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 04:30:17 +0000
Message-ID: <276158.rc1435471455@nixpkgs.nixlore.dev>
In-Reply-To: <276158.rc1435451863@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.rc1435451863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435471455
X-GitHub-Login: paulsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pushup web framework for Go";
> +    homepage = "https://pushup.adhoc.dev/";
> +    license = licenses.mit;
> +    changelog =
> +      "https://github.com/adhocteam/${pname}/blob/${src.rev}/CHANGELOG.md";

@Janik-Haag Thank you for your review of my PR. I believe I have addressed your requests in the latest commits,
