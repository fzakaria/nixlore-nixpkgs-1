From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Wed, 08 Nov 2023 11:41:13 +0000
Message-ID: <265368.rc1386487095@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1386487095
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.md b/nixos/modules/services/matrix/maubot.md
> @@ -0,0 +1,103 @@
> [...]
> +       matrix.example.org:
> +           url: https://matrix.example.org
> +           secret: your-very-secret-key
> +   ```
> +10. Restart Maubot after editing `/var/lib/maubot/config.yaml`,and
> +    Maubot will be available at
> +    `https://matrix.example.org/_matrix/maubot`. If you want to use
> +    `mbc` CLI, it's available using the `maubot` package (`nix-shell -p

```suggestion
    `https://matrix.example.org/_matrix/maubot`. If you want to use the
    `mbc` CLI, it's available using the `maubot` package (`nix-shell -p
```
