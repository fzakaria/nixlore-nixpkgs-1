From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sun, 06 Oct 2024 12:06:08 +0000
Message-ID: <326945.rc1789055159@nixpkgs.nixlore.dev>
In-Reply-To: <326945.r2350518348@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev> <326945.r2350518348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1789055159
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "timew-sync-client";
> +  version = "1.0.1-unstable-2024-06-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "timewarrior-synchronize";
> +    repo = "timew-sync-client";
> +    rev = "90588baf3cf74e2270fa23f891f4d7077238fdca";
> +    hash = "sha256-k67iKIfAxYK3i0fbDWEMKr638mmeihd6VvVaYFLCfsw=";

```suggestion
  version = "1.0.1-unstable-2024-08-05";

  src = fetchFromGitHub {
    owner = "timewarrior-synchronize";
    repo = "timew-sync-client";
    rev = "de3442bd29b071f54cd1e10af99f3378a83b4794";
    hash = "sha256-AKRAMEUTIPvR+kaEZZYjd4II2KzYZTwRgGzFMGD5aio=";
```

Newer version as there have been multiple commits since the creation of this PR
