From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 17 Feb 2025 18:10:49 +0000
Message-ID: <351647.c2663825034@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2663825034
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I never made one. Also on a private session I can download it.
It may be a region block, idk why tho.

Looks like it only happens after I open it from a link that adds a referer header.
```bash
$ curl 'https://download01.xp-pen.com/file/2024/12/XPPenLinux4.0.5-241126.tar.gz' -H 'Referer: foo'
# access denied
$ curl 'https://download01.xp-pen.com/file/2024/12/XPPenLinux4.0.5-241126.tar.gz'
# works
```

I'll update it to 4.0.5, thanks! Edit: there's also 4.0.7, updated 2 days ago
