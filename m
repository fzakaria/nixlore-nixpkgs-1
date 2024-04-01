From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musescore: set meta.platforms, fix typo
Date: Mon, 01 Apr 2024 09:08:06 +0000
Message-ID: <300553.r1970950433@nixpkgs.nixlore.dev>
In-Reply-To: <300553@nixpkgs.nixlore.dev>
References: <300553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300553#pullrequestreview-1970950433
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fixes! TBH it would be nice to split this into commits:

```
musescore: remove unused `fetchpatch`
musescore: fix typo in Darwin `postInstall`
musescore: set meta.platforms
```

And actually the later seems unnecessary to me, as this is pretty much the default, especially for GUI packages. Even if it would have been necessary, perhaps `platforms.unix` is better.
