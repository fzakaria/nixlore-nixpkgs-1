From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.11] merkuro-calendar segfaults
Date: Sun, 31 Dec 2023 15:02:47 +0000
Message-ID: <277742.c1872969944@nixpkgs.nixlore.dev>
In-Reply-To: <277742@nixpkgs.nixlore.dev>
References: <277742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277742#issuecomment-1872969944
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have

```console
$ echo $LANG
de_DE.UTF-8
$ echo $LANGUAGE
de
```

With `LANGUAGE=C merkuro-calendar` everything seems to work.
