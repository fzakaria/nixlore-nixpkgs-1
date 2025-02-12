From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Wed, 12 Feb 2025 16:16:22 +0000
Message-ID: <368427.rc1952988422@nixpkgs.nixlore.dev>
In-Reply-To: <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev> <368427.patch.ead67ac21057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#discussion_r1952988422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    libGL
> +    libsecret
> +  ];
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Multi-platform media application that allows you to watch content from multiple platforms in a single application";

```suggestion
    description = "Cross-platform application to stream and download content from various sources";
```
