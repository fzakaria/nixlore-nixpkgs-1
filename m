From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2025.1.2
Date: Thu, 06 Mar 2025 12:28:36 +0000
Message-ID: <384648.rc1983268548@nixpkgs.nixlore.dev>
In-Reply-To: <384648.patch.26aa3f8c6e83@nixpkgs.nixlore.dev>
References: <384648@nixpkgs.nixlore.dev> <384648.patch.26aa3f8c6e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384648#discussion_r1983268548
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Desktop API client for organizing and executing REST, GraphQL, and gRPC requests";
> +    homepage = "https://yaak.app/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ syedahkam ];

```suggestion
    maintainers = with lib.maintainers; [ redyf ];
```
Since you created this PR.
