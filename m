From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulumi language plugin warning
Date: Fri, 01 Mar 2024 17:25:42 +0000
Message-ID: <285848.c1973590756@nixpkgs.nixlore.dev>
In-Reply-To: <285848@nixpkgs.nixlore.dev>
References: <285848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285848#issuecomment-1973590756
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there should be anything to do on Nixpkgs side. The only "fix" I can think of is to put all the binaries into a single nixpkgs package (like what `pulumi-bin` package is). I don't like this approach though, as nixpkgs is designed around separation, and most of the time a user only needs `pulumi` binary with a single language engine binary. I'd argue that requiring all the binaries to be in the same directory is a bad packaging decision.

The warning is rather harmless, in my opinion, so can we all just ignore it? The linked issue also suggests that upstream is fine with a compromise on their end and is open to a community PR.
