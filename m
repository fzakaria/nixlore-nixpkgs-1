From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-kes: Init at 2025-03-12T09-35-18Z
Date: Sun, 04 May 2025 00:16:28 +0000
Message-ID: <403852.rc2072488630@nixpkgs.nixlore.dev>
In-Reply-To: <403852.patch.3f3927f752db@nixpkgs.nixlore.dev>
References: <403852@nixpkgs.nixlore.dev> <403852.patch.3f3927f752db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403852#discussion_r2072488630
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio-kes/package.nix b/pkgs/by-name/mi/minio-kes/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://min.io/docs/kes/concepts/";
> +    description = "Key Managament Server for Object Storage and more";
> +    license = licenses.agpl3Plus;
> +    teams = [ teams.helsinki-systems ];
> +    mainProgram = "kes";
> +  };
> +}

```suggestion
})
```
