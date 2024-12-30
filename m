From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: include darwin-specific paths
Date: Mon, 30 Dec 2024 10:01:43 +0000
Message-ID: <369094.c2565267053@nixpkgs.nixlore.dev>
In-Reply-To: <369094@nixpkgs.nixlore.dev>
References: <369094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369094#issuecomment-2565267053
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zed-editor` build passes, with a signifcant decrease in binary size too.

Before:
```
$ du -hs result/Applications/Zed.app/Contents/MacOS
179M     result/Applications/Zed.app/Contents/MacOS
```

After:
```
$ du -hs result/Applications/Zed.app/Contents/MacOS
148M     result/Applications/Zed.app/Contents/MacOS
```
