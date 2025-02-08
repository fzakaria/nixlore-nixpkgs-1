From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 23:53:51 +0000
Message-ID: <380196.c2645987492@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645987492
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why didn't we just grep the failed builds for "noBrokenSymlinks"?
> 
> That would be very computationally heavy and isn't really possible.

It wouldn't even take half an hour to search through tens of GBs of logs, there are only 11k failed drvs. and you've already spent much longer than that to build all of them. did anyone even think to try? 

Rust builds the entirety of `crates.io` for changes that might cause backward incompatibility, because they care.
