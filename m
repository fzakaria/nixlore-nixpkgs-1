From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Mon, 23 Dec 2024 00:47:56 +0000
Message-ID: <361006.c2558696076@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2558696076
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe putting `test_consume_file` in the `disabledTests`?

https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/pkgs/by-name/pa/paperless-ngx/package.nix#L304

There are already a bunch of tests in there.

On  the other hand, I found this discussion on their page https://github.com/paperless-ngx/paperless-ngx/discussions/8517 
not the same error, but it seems celery is opening a lot of threads and files.
