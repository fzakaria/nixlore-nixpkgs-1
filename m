From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless thinks that consumption dir doesn't exist
Date: Tue, 31 Dec 2024 15:30:20 +0000
Message-ID: <369663.c2566537842@nixpkgs.nixlore.dev>
In-Reply-To: <369663@nixpkgs.nixlore.dev>
References: <369663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369663#issuecomment-2566537842
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share the result of running `namei -l /mnt/data/share`?

```
❯ namei -l /mnt/data/share
f: /mnt/data/share
drwxr-xr-x root root  /
drwxr-xr-x root root  mnt
drwxrwxrwx root root  data
drwxrwx--- root users share
```
