From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 22:10:22 +0000
Message-ID: <353513.rc1835106161@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835106161
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +There are two key inputs to the redirect system:
> +
> +1. The current set of identifiers
> +2. A list of their historical locations
> +
> +One is accessible during the build process, and the other by fetching the Git history.
> +Doing both of these during the build is not feasible, and to have an external command handling the Git history would require some form of communication between it and the build process.
> +This quickly gets complicated.

```suggestion
However, analysing hundreds of thousands of commits during the build process is impractical.
```

Let's not go into vagueness about alternatives considered. Either spell them out or leave them out.
