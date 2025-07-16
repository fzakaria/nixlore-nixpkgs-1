From: "jgarvin" <jgarvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Wed, 16 Jul 2025 18:40:56 +0000
Message-ID: <402179.c3079849445@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3079849445
X-GitHub-Login: jgarvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jgarvin](https://github.com/jgarvin): The standalone Linux binaries are not expected to work on NixOS. I'm getting the following error: `SSL: CERTIFICATE_VERIFY_FAILED`.

They're fully statically linked, so I don't see why they shouldn't work

```
$ ldd ~/Downloads/yt-dlp_linux 
	not a dynamic executable
```
