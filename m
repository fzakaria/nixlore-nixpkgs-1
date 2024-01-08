From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fhs-bubblewrap: provide session dbus in privateTmp
Date: Mon, 08 Jan 2024 02:14:55 +0000
Message-ID: <279464.c1880300656@nixpkgs.nixlore.dev>
In-Reply-To: <279464@nixpkgs.nixlore.dev>
References: <279464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279464#issuecomment-1880300656
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it does in fact handle the exact case you posted, @tejing1 

```console
$ [[ "unix:path=/tmp/dbus-uVdiGZloVh,guid=5fbdec19ce28476fab6c45fc659b271c" =~ unix:path=([^,]*) ]]; echo "${BASH_REMATCH[1]}"
/tmp/dbus-uVdiGZloVh
```

Otherwise: point taken
