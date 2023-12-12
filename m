From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `man` page of `GNU parallel`
Date: Tue, 12 Dec 2023 06:17:49 +0000
Message-ID: <273650.c1851369067@nixpkgs.nixlore.dev>
In-Reply-To: <273650@nixpkgs.nixlore.dev>
References: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650#issuecomment-1851369067
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix shell nixpkgs#parallel` have the manpage but only `parallel` in `environment.systemPackages` does not.
Adding `parallel.man` solve my problem. Thank you so much!
