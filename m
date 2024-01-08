From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Mon, 08 Jan 2024 21:10:37 +0000
Message-ID: <275620.c1881826475@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1881826475
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notmuch is failing
```
notmuch>  FAIL   Config list from python (traditional)
notmuch>        --- T055-path-config.19.EXPECTED        2024-01-08 21:02:14.227718960 +0000
notmuch>        +++ T055-path-config.19.OUTPUT  2024-01-08 21:02:14.233718985 +0000
notmuch>        @@ -1,10 +0,0 @@
notmuch>        -database.autocommit
notmuch>        -database.backup_dir
notmuch>        -database.hook_dir
notmuch>        -database.mail_root
notmuch>        -database.path
notmuch>        -maildir.synchronize_flags
notmuch>        -new.tags
notmuch>        -user.name
notmuch>        -user.other_email
notmuch>        -user.primary_email
notmuch> Traceback (most recent call last):
notmuch>   File "<stdin>", line 1, in <module>
notmuch> ModuleNotFoundError: No module named 'notmuch2'
```
