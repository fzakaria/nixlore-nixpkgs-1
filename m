From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Tue, 18 Jun 2024 03:12:02 +0000
Message-ID: <316730.rc1643682584@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1643682584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +            -o "man/man1/asfa-$cmd.1" \
> +            "$out/bin/asfa $cmd"
> +    done
> +
> +    installManPage man/man1/*.1
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

Memo: https://github.com/NixOS/nixpkgs/issues/208242
