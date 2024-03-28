From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: init at 0.9
Date: Thu, 28 Mar 2024 11:59:14 +0000
Message-ID: <299712.rc1542796070@nixpkgs.nixlore.dev>
In-Reply-To: <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
References: <299712@nixpkgs.nixlore.dev> <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299712#discussion_r1542796070
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop client for nostr, an open social media protocol";
> +    downloadPage = "https://github.com/mikedilger/gossip/releases/tag/${version}";
> +    homepage = "https://github.com/mikedilger/gossip";
> +    license = licenses.mit;
> +    mainProgram = pname;

```suggestion
    mainProgram = "gossip";
```
