From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratchet: init at 0.7.0
Date: Sun, 07 Apr 2024 16:28:04 +0000
Message-ID: <282464.rc1555006208@nixpkgs.nixlore.dev>
In-Reply-To: <282464.patch.70f6c4bb307c@nixpkgs.nixlore.dev>
References: <282464@nixpkgs.nixlore.dev> <282464.patch.70f6c4bb307c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282464#discussion_r1555006208
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    in
> +    [ "-skip" (lib.concatStringsSep "|" skippedTests) ];
> +
> +  meta = with lib; {
> +    description = "A tool for securing CI/CD workflows with version pinning";
> +    homepage = "https://github.com/sethvargo/ratchet";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ryanccn ];

```suggestion
    maintainers = with maintainers; [ ryanccn ];
    mainProgram = "ratchet";
```
