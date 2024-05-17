From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Fri, 17 May 2024 02:21:55 +0000
Message-ID: <311799.rc1604260551@nixpkgs.nixlore.dev>
In-Reply-To: <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1604260551
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Ratchet: A tool for securing CI/CD workflows with version pinning.";
> +    mainProgram = "ratchet";
> +    downloadPage = "https://github.com/sethvargo/ratchet";
> +    homepage = "https://github.com/sethvargo/ratchet";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [cameronraysmith];

```suggestion
    maintainers = with maintainers; [ cameronraysmith ];
```

You may want to run `nix shell nixpkgs/master#nixfmt-rfc-style -c nixfmt pkgs/by-name/ra/ratchet/package.nix` to auto format it to match conventions
