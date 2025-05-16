From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] upsies: init at 2025.04.21
Date: Fri, 16 May 2025 19:35:49 +0000
Message-ID: <407500.c2887531429@nixpkgs.nixlore.dev>
In-Reply-To: <407500@nixpkgs.nixlore.dev>
References: <407500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407500#issuecomment-2887531429
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The formatting check looks to be borked, it's failing on `lib/.version`...

```
ERRO formatter | editorconfig-checker[1]: failed to apply with options '[-disable-indent-size]': exit status 1

lib/.version:
        No final newline expected

1 errors found
```
