From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Sat, 23 Nov 2024 19:37:55 +0000
Message-ID: <266274.rc1855255990@nixpkgs.nixlore.dev>
In-Reply-To: <266274.rc1855248136@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev> <266274.rc1855248136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#discussion_r1855255990
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch b/pkgs/by-name/uf/ufetch/0001-optimize-packages-command.patch

So a minor oopsie I made here, initially I had `printf ''` and later changed it to true.
Since a tag has been made, let's live with printf, the command output is the same no matter what.

```console
$ true | wc -l
0
$ printf '' | wc -l
0
```
