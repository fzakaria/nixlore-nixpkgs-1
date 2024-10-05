From: "saghirb" <saghirb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 05 Oct 2024 11:11:38 +0000
Message-ID: <345140.c2395021850@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2395021850
X-GitHub-Login: saghirb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thanks to @b-rodrigues for his clear [instructions](https://gist.github.com/b-rodrigues/06d2fac15c80b7b6bc8495a935fe4281). I ran them on an x86_64-darwin machine and positron opens as in the images above except I get the following error:

```
$ positron
[1005/113239.012911:ERROR:codesign_util.cc(109)] SecCodeCheckValidity: Error Domain=NSOSStatusErrorDomain Code=-67062 "(null)" (-67062)
```

It could be linked to this VSCode issue: https://github.com/microsoft/vscode/issues/204085
