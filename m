From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactop: init at 0.1.8
Date: Mon, 03 Jun 2024 10:30:32 +0000
Message-ID: <316685.rc1624193322@nixpkgs.nixlore.dev>
In-Reply-To: <316685.patch.3b6aab1336a6@nixpkgs.nixlore.dev>
References: <316685@nixpkgs.nixlore.dev> <316685.patch.3b6aab1336a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316685#discussion_r1624193322
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Apple Silicon Monitor Top written in pure Golang";

The following might be a more useful description:
```suggestion
    description = "Terminal-based monitoring tool "top" designed to display real-time metrics for Apple Silicon chips";
```
