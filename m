From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Fri, 10 May 2024 08:05:40 +0000
Message-ID: <310507.c2104141124@nixpkgs.nixlore.dev>
In-Reply-To: <310507@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#issuecomment-2104141124
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't close it, there is a bug that needs fixing. `'lib.cleanSource` just wasn't the way to solve it. 

`lib.cleanSource` is still useful to know about, it is elegant and it did work on my machine.
