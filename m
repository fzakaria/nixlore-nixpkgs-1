From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Sun, 29 Jun 2025 09:57:33 +0000
Message-ID: <420832.c3016509351@nixpkgs.nixlore.dev>
In-Reply-To: <420832@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#issuecomment-3016509351
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn @acid-bong Thanks for your reviews. I think I have implemented almost everything.

I had to leave the `meta = with lib`, otherwise `maintainers, licenses` would need to be defined with `lib.`. 
In addition, I could not get the `sourceRoot` to work. At the end of compilation, I always got this error message `/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: cannot open output file ../mfaktc: Permission denied`
Maybe you can help me get this running.
