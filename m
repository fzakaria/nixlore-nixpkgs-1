From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Reword the system switch chapter
Date: Fri, 20 Oct 2023 13:49:41 +0000
Message-ID: <262300.rc1367003493@nixpkgs.nixlore.dev>
In-Reply-To: <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
References: <262300@nixpkgs.nixlore.dev> <262300.patch.20d2eee89c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262300#discussion_r1367003493
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -1,50 +1,50 @@
> [...]
> -the actions but rather prints what it would do if you called it with `test`.
> -This feature can be used to check what service states would be changed if the
> -configuration was switched to.
> +which is located at `$out/bin/switch-to-configuration` in a NixOS system. The
> +script is called with the action that is to be performed, such as `switch`, `test`,
> +`boot`. There is also the `dry-activate` action which does not actually perform
> +the actions but rather prints out what it would do if you called it with `test`.
> +This feature can be used to check chich service states would be changed if the

chich -> which?
