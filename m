From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Tue, 08 Oct 2024 01:47:46 +0000
Message-ID: <346844.rc1791072297@nixpkgs.nixlore.dev>
In-Reply-To: <346844.patch.c2b559af4728@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev> <346844.patch.c2b559af4728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#discussion_r1791072297
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open-source APM & Observability tool";
> +    homepage = "https://coroot.com";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ errnoh ];
> +  };

```suggestion
  meta = {
    description = "Open-source APM & Observability tool";
    homepage = "https://coroot.com";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ errnoh ];
  };
```
  See: #208242
