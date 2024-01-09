From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmtiles: init at 1.12.0
Date: Tue, 09 Jan 2024 11:21:23 +0000
Message-ID: <279791.rc1445964742@nixpkgs.nixlore.dev>
In-Reply-To: <279791@nixpkgs.nixlore.dev>
References: <279791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279791#discussion_r1445964742
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/pmtiles/default.nix b/pkgs/applications/gis/pmtiles/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv $out/bin/go-pmtiles $out/bin/pmtiles
> +  '';
> +
> +  meta = with lib; {
> +    description = "The single-file utility for creating and working with PMTiles archives.";
> +    homepage = "https://github.com/protomaps/go-pmtiles";
> +    license = licenses.bsd3;
> +    maitainers = [ maintainers.theaninova ];

```suggestion
    maintainers = [ maintainers.theaninova ];
```
