From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvdtools: init at 0.1.5
Date: Sat, 20 Jan 2024 04:48:04 +0000
Message-ID: <282156.rc1460206230@nixpkgs.nixlore.dev>
In-Reply-To: <282156.patch.6785cd4ae37a@nixpkgs.nixlore.dev>
References: <282156@nixpkgs.nixlore.dev> <282156.patch.6785cd4ae37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282156#discussion_r1460206230
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvdtools/package.nix b/pkgs/by-name/nv/nvdtools/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tools to work with the feeds (vulnerabilities, CPE dictionary etc.) distributed by National Vulnerability Database";
> +    homepage = "https://github.com/facebookincubator/nvdtools";
> +    changelog = "https://github.com/facebookincubator/nvdtools/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ fab ];
> +    mainProgram = "nvdtools";

There doesn't seem to exist any executable named nvdtools

```suggestion
```
