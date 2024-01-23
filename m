From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nyxt
Date: Tue, 23 Jan 2024 03:40:45 +0000
Message-ID: <282994.c1905239387@nixpkgs.nixlore.dev>
In-Reply-To: <282994@nixpkgs.nixlore.dev>
References: <282994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282994#issuecomment-1905239387
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice your output log:
```
debugger invoked on a ASDF/FIND-COMPONENT:MISSING-DEPENDENCY in thread
#<THREAD tid=442 "main thread" RUNNING {10004B0113}>:
  Component ASDF/USER::SWANK not found, required by #<NASDF-SYSTEM "nyxt">
```
I think your issue isn't on `rm`, but swank which causes that failure generating nyxt binary.
