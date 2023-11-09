From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python2: fix build with clang 16 on x86_64-darwin
Date: Thu, 09 Nov 2023 05:53:50 +0000
Message-ID: <266358.c1803207540@nixpkgs.nixlore.dev>
In-Reply-To: <266358@nixpkgs.nixlore.dev>
References: <266358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266358#issuecomment-1803207540
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266358` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- cassandra_3_0
- cassandra_3_11
- manta
- neard
- neard.dev
- oni2
- platypus
- python2
- python27
- python27Full
- python2Full
- resholve
- resholve.dist
- rubyPackages.libv8
- rubyPackages_2_7.libv8
- rubyPackages_3_0.libv8
- rubyPackages_3_1.libv8
- rubyPackages_3_2.libv8
- rubyPackages_3_3.libv8
- storm

  14 packages built:

- bash-preexec
- bashup-events32
- bashup-events44
- bats
- git-ftp
- ix
- lftp
- locate-dominating-file
- mons
- msmtp
- packcc
- pdf2odt
- shunit2
- yadm
