From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undertime: init at 4.0.0
Date: Thu, 06 Jun 2024 19:09:15 +0000
Message-ID: <315148.rc1630086745@nixpkgs.nixlore.dev>
In-Reply-To: <315148.patch.b06dd0206a99@nixpkgs.nixlore.dev>
References: <315148@nixpkgs.nixlore.dev> <315148.patch.b06dd0206a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315148#discussion_r1630086745
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertime/package.nix b/pkgs/by-name/un/undertime/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    termcolor
> +    tabulate
> +    tzlocal
> +  ];
> +
> +  meta = {
> +    changelog = "https://gitlab.com/anarcat/undertime/-/raw/${version}/debian/changelog";
> +    description = "pick a meeting time across timezones from the commandline";

🔠 Would be nice to start the description with an uppercase letter :)

```suggestion
    description = "Pick a meeting time across timezones from the commandline";
```
