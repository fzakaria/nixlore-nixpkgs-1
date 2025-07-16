From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Wed, 16 Jul 2025 15:27:14 +0000
Message-ID: <402179.c3079146928@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3079146928
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case others run into this, ad hoc use with the workaround on https://github.com/NixOS/nixpkgs/pull/413385https://github.com/NixOS/nixpkgs/pull/413385 could also be

```sh
$ nix run github:nmouha/nixpkgs/patch-1#yt-dlp
```
