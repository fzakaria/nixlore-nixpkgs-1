From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: 1.6.2 -> 1.7.1
Date: Wed, 21 May 2025 08:39:52 +0000
Message-ID: <409212.c2897108019@nixpkgs.nixlore.dev>
In-Reply-To: <409212@nixpkgs.nixlore.dev>
References: <409212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409212#issuecomment-2897108019
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no it seems to default to a different pastebin entirely?

1.6.2:

```
$ echo "hoi" | pastebinit -V
POSTing to: https://dpaste.com/api/v2/
Params: b'poster=aengelen&title=&content=hoi&syntax=text&expiry_days=30'
https://dpaste.com/4ALKJ3PHV
```

1.7.1:

```
$ echo "hoi" | pastebinit -V
POSTing to: https://bpa.st/api/v1/paste
Params: b'{"name": "", "content": "hoi", "lexer": "text", "expiry": "1month"}'
Failed to contact the server: HTTP Error 400: Bad Request
```
