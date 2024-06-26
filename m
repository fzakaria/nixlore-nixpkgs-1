From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 02:51:17 +0000
Message-ID: <322512.rc1653853949@nixpkgs.nixlore.dev>
In-Reply-To: <322512.patch.a70ab58960c2@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.patch.a70ab58960c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1653853949
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
> @@ -0,0 +1,29 @@
> +name: Check shell.nix

```suggestion
name: "Check shell"
```

To make it consistent with the others
