From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highctidh: init at 1.0.2025051200
Date: Sun, 30 Aug 2026 01:40:47 +0000
Message-ID: <394284.rc3888185714@nixpkgs.nixlore.dev>
In-Reply-To: <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev> <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284#discussion_r3888185714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/vula/highctidh";
> +    description = "high-ctidh fork as a portable shared library";
> +    maintainers = with maintainers; [ mightyiam ];
> +    license = licenses.publicDomain;

```suggestion
  meta = {
    homepage = "https://codeberg.org/vula/highctidh";
    description = "high-ctidh fork as a portable shared library";
    maintainers = with lib.maintainers; [ mightyiam ];
    license = lib.licenses.publicDomain;
```
