From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davmail: 6.1.0 -> 6.2.0
Date: Tue, 21 Nov 2023 08:26:18 +0000
Message-ID: <268842.c1820444720@nixpkgs.nixlore.dev>
In-Reply-To: <268842@nixpkgs.nixlore.dev>
References: <268842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268842#issuecomment-1820444720
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. Can I trouble you to do the following as well:

1. add `coreutils` and `gnugrep` to the top
2. replace the line where we fiddle with the path to this: `--prefix PATH : ${lib.makeBinPath [ jre' coreutils gnugrep]} \`

This is to avoid a number of warnings from the launcher script.
