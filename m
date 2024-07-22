From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aquamarine: init at 0.1.1; hyprwayland-scanner: 0.3.10 -> 0.4.0; hyprlock: 0.4.0 -> 0.4.1
Date: Mon, 22 Jul 2024 09:37:05 +0000
Message-ID: <328960.rc1686267724@nixpkgs.nixlore.dev>
In-Reply-To: <328960.rc1686143695@nixpkgs.nixlore.dev>
References: <328960@nixpkgs.nixlore.dev> <328960.rc1686143695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328960#discussion_r1686267724
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +
> +  dontStrip = true;

```bash
du /nix/store/HASH-aquamarine-0.1.1 -h 
```

shows that it is around 18 MB (without stripping)
with stripping it is 1.6 MB.
