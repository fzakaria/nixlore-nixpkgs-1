From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Reword the system switch chapter
Date: Fri, 20 Oct 2023 13:55:27 +0000
Message-ID: <262300.rc1367010460@nixpkgs.nixlore.dev>
In-Reply-To: <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
References: <262300@nixpkgs.nixlore.dev> <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262300#discussion_r1367010460
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -1,50 +1,50 @@
> [...]
> +script is called with the action that is to be performed, such as `switch`, `test`,
> +`boot`. There is also the `dry-activate` action which does not actually perform
> +the actions but rather prints out what it would do if you called it with `test`.
> +This feature can be used to check chich service states would be changed if the
> +configuration were switched to.
>  
> -If the action is `switch` or `boot`, the bootloader is updated first so the
> +If the action is `switch` or `boot`, the boot loader will be updated first, so the

Unrelated to this PR, as this is only rewording an existing text, but I think `switch-to-configuration boot` only installs a boot loader, but does *not* make the configuration the active one on the next boot: https://github.com/NixOS/nixpkgs/issues/82851
