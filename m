From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 22:13:06 +0000
Message-ID: <353513.rc1835108034@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835108034
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +- Computing redirects against previous revisions of the repository would be more space-efficient, but impractically slow.
> +    - It would also require keeping an impure or ever-moving reference to those other revisions.
> +    - The static mapping acts like a semi-automatically updated cache that we drag along with version history
> +    - Other setups, such as a dedicated service to cache a history of moved content, are more complicated and would still be impure
> +- Checking in large amounts of data that is touched often, bears a risk of more merge conflicts or related build failures
> +
> +
> +A solution picked here is to have a static mapping of the historical locations checked into the Git tree, such that it can be read during the build process.

```suggestion
The solution picked here is to have a static mapping of the historical locations checked into the Git tree, such that it can be read during the build process.
```
