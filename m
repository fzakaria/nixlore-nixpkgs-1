From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.4 -> 0.17.1
Date: Fri, 25 Oct 2024 21:49:51 +0000
Message-ID: <332712.c2438929045@nixpkgs.nixlore.dev>
In-Reply-To: <332712@nixpkgs.nixlore.dev>
References: <332712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332712#issuecomment-2438929045
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting…
```
       >         gcc: error: unrecognized command-line option '-m64'
```

The test fail but it definitely work on osx or arm machine (I mean `ko` itself).

How is `GOGCCFLAGS` set on the tests ?
