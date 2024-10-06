From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sun, 06 Oct 2024 12:10:47 +0000
Message-ID: <326945.rc1789057389@nixpkgs.nixlore.dev>
In-Reply-To: <326945.r2350518348@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev> <326945.r2350518348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1789057389
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Client component of timewarrior synchronization application";
> +    mainProgram = "timew-sync-client";
> +    homepage = "https://github.com/timewarrior-synchronize/timew-sync-client";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ evris99 ];

```suggestion
    maintainers = with lib.maintainers; [ evris99 errnoh ];
```

I don't mind co-maintaining as I'm actively using almost identical package already.
