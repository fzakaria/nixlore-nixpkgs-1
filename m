From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Sun, 11 Feb 2024 00:15:55 +0000
Message-ID: <287858.rc1485380945@nixpkgs.nixlore.dev>
In-Reply-To: <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.patch.dd723b0155eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1485380945
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cargoSha256 = "";
> +
> +    meta = with lib; {
> +    description = "Activity and idle watchers";
> +    longDescription = ''
> +    Awatcher is a window activity and idle watcher with an optional tray and UI for statistics. The goal is to compensate
> +    the fragmentation of desktop environments on Linux by supporting all reportable environments, to add more
> +    flexibility to reports with filters, and to have better UX with the distribution by a single executable.

```suggestion
      Awatcher is a window activity and idle watcher with an optional tray and UI for statistics. The goal is to compensate
      the fragmentation of desktop environments on Linux by supporting all reportable environments, to add more
      flexibility to reports with filters, and to have better UX with the distribution by a single executable.
```
