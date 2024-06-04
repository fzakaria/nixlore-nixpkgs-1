From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Tue, 04 Jun 2024 21:56:35 +0000
Message-ID: <316730.rc1626647858@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1626647858
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +            "--version-string=${version}" \
> +            -o "$out/man/man1/asfa-$cmd.1" \
> +            "$out/bin/asfa $cmd"
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "Avoid sending file attachments by uploading them via SSH to a remote site and sharing a publicly-accessible URL with non-guessable (hash-based) prefix instead.";

IIRC `meta.description` shouldn't end with a period

```suggestion
    description = "Avoid sending file attachments by uploading them via SSH to a remote site and sharing a publicly-accessible URL with non-guessable (hash-based) prefix instead";
```
