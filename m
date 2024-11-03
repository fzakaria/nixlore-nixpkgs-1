From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Sun, 03 Nov 2024 13:19:19 +0000
Message-ID: <345703.rc1826981105@nixpkgs.nixlore.dev>
In-Reply-To: <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1826981105
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "An implementation of modern parity game solvers";
> +    homepage = "https://github.com/trolando/oink";
> +    maintainers = [ maintainers.mgttlinger ];
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "An implementation of modern parity game solvers";
    homepage = "https://github.com/trolando/oink";
    maintainers = [ lib.maintainers.mgttlinger ];
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
```
