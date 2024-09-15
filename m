From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update `Installing` section
Date: Sun, 15 Sep 2024 18:47:02 +0000
Message-ID: <341995.rc1760264471@nixpkgs.nixlore.dev>
In-Reply-To: <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
References: <341995@nixpkgs.nixlore.dev> <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341995#discussion_r1760264471
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -515,15 +523,14 @@ Use the following commands:
>      menu. This allows you to easily roll back to a previous
>      configuration if something goes wrong.
>  
> -    You should log in and change the `root` password with `passwd`.
> +    Use your declared user account to log in. If you didn’t
> +    declare one, you should still be able to log in using
> +    the `root` user.

Use one line per sentence, this is easier on the diffs (already to be seen in review suggestions). No need to follow the surrounding format. 

```suggestion
    Use your declared user account to log in.
    If you didn’t declare one, you should still be able to log in using the `root` user.
```
