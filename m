From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 22:04:05 +0000
Message-ID: <353513.rc1835102120@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835102120
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +This allows us to catch:
> +- Identifiers that were removed or renamed
> +- Content that was moved from one location to another
> +- Various consistency errors in the redirects mapping
> +
> +### Design considerations
> +
> +The creation, movement, and removal of every identifier is captured in the Git history of the Nixpkgs repo.

```suggestion
The creation, movement, and removal of every identifier is captured in the Git history.
```
