From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre2: man pages like `pcre2syntax` are not installed
Date: Sun, 13 Oct 2024 08:41:48 +0000
Message-ID: <348167.c2408886310@nixpkgs.nixlore.dev>
In-Reply-To: <348167@nixpkgs.nixlore.dev>
References: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167#issuecomment-2408886310
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's side-effect of `devdoc` presence in `outputs`. AFAIU it's a fallback location to `devman` output. `man3` is moved here to `devman`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh#L152
