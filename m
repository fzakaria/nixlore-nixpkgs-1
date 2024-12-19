From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-pomodoro-watcher: init at 0-unstable-2023-12-20
Date: Thu, 19 Dec 2024 06:16:19 +0000
Message-ID: <356954.rc1891210501@nixpkgs.nixlore.dev>
In-Reply-To: <356954.patch.c5c3bde2fb30@nixpkgs.nixlore.dev>
References: <356954@nixpkgs.nixlore.dev> <356954.patch.c5c3bde2fb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356954#discussion_r1891210501
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix b/pkgs/by-name/gn/gnome-pomodoro-watcher/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "7c1443d470c9a6bfc07fd9d26a138f136de96515";
> +    hash = "sha256-VQjjLK2gnxbf7CzRjNrS/562fBGVAFMTxj6F71hOXrU=";
> +  };
> +
> +  cargoHash = "sha256-xhp+RZtY+55f4qK97t02LHZkXkGH94YYcHArpJxqQ5k=";
> +
> +  meta = with lib; {
> +    description = "A helper tool to watch GNOME Pomodoro timer";

```suggestion
    description = "Helper tool to watch GNOME Pomodoro timer";
```
