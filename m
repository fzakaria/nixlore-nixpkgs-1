From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working
Date: Tue, 12 Nov 2024 02:01:56 +0000
Message-ID: <353882.c2469440943@nixpkgs.nixlore.dev>
In-Reply-To: <353882@nixpkgs.nixlore.dev>
References: <353882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353882#issuecomment-2469440943
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#345326 updated curl-cffi to 0.7.2, which is not supported by yt-dlp:

```shellsession
$ yt-dlp --list-impersonate-targets -v
...
[debug] Optional libraries: Cryptodome-3.20.0, brotlicffi-1.1.0.0, certifi-2024.08.30, curl_cffi-0.7.2 (unsupported), mutagen-1.47.0, requests-2.32.3, secretstorage-3.3.3, sqlite3-3.46.1, urllib3-2.2.3, websockets-13.1
...
```

https://github.com/yt-dlp/yt-dlp/blob/a9f85670d03ab993dc589f21a9ffffcad61392d5/yt_dlp/networking/_curlcffi.py#L34-L36
