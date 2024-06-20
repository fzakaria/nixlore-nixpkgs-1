From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Thu, 20 Jun 2024 14:38:24 +0000
Message-ID: <319310.rc1647696000@nixpkgs.nixlore.dev>
In-Reply-To: <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev> <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#discussion_r1647696000
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  passthru = {
> +    tests = nixosTests.n8n;
> +  };
> +
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    description = "Free and source-available fair-code licensed workflow automation tool. Easily automate tasks across different services";

```suggestion
    description = "Free and source-available fair-code licensed workflow automation tool";
```
`meta.description` should be a single sentence.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
