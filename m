From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Mon, 17 Feb 2025 20:25:49 +0000
Message-ID: <369312.c2664015608@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2664015608
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure what's up with `multipass` my build fails with an error like this, that seems... odd?

```
┃ error: builder for '/nix/store/76m5rq1q63h3pm2c4ql1myx673c06zc8-flutter-cache-dir.drv' failed with exit code 1;
┃        last 1 log lines:
┃        > error: executing '/nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37/bin/bash': Undefined error: 0
┃        For full logs, run 'nix log /nix/store/76m5rq1q63h3pm2c4ql1myx673c06zc8-flutter-cache-dir.drv'.
```

@trofi what kind of failures do you get?
