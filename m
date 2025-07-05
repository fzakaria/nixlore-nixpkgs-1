From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: remove bundled jre on darwin
Date: Sat, 05 Jul 2025 08:41:58 +0000
Message-ID: <421252.c3038525375@nixpkgs.nixlore.dev>
In-Reply-To: <421252@nixpkgs.nixlore.dev>
References: <421252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421252#issuecomment-3038525375
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it a regression? We have changed `dbeaver.ini` so unless there is a kind of treehash or something, I don't expect it to break.

Yes.  The output of `open ./result/Applications/dbeaver.app/Contents/MacOS/dbeaver` is:

> The operation couldn’t be completed. Unable to locate a Java Runtime.
> Please visit http://www.java.com for information on installing Java.
