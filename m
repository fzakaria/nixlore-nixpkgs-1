From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 04:58:32 +0000
Message-ID: <341219.c2362825065@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362825065
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does have some glib entries though

```
rg --pcre2 "glib(?!c)" debug_steam.bash.log -C 2 > glib-entries.txt
```

[glib-entries.txt](https://github.com/user-attachments/files/17070007/glib-entries.txt)
