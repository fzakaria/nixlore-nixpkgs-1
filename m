From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Sat, 06 Apr 2024 01:24:25 +0000
Message-ID: <301876.rc1554473458@nixpkgs.nixlore.dev>
In-Reply-To: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev> <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#discussion_r1554473458
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fhomolka/qpakman";
> +    description = "A command-line tool for managing PAK and WAD files from QuakeI/II & Hexen II";
> +    longDescription = '''';
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];

Do you want to add yourself as a maintainer? To do so, you'll want to add yourself to [`maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). See [the documentation](https://github.com/NixOS/nixpkgs/tree/master/maintainers). I believe it is fine to do this in the same PR as other changes as long as it's in a separate commit before the commit adding the actual package.
