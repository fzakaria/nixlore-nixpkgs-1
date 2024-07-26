From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegastrike: init at 0.8.0
Date: Fri, 26 Jul 2024 13:52:24 +0000
Message-ID: <285802.r2201826815@nixpkgs.nixlore.dev>
In-Reply-To: <285802@nixpkgs.nixlore.dev>
References: <285802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285802#pullrequestreview-2201826815
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my machine, it fails when I try to build it due to a compilation error with types mismatching. I am running macOS, which might be the cause, but I suggest you try different versions of gcc (that is missing in your build inputs!) to see what works. Ideally, you'd try plain `gcc`, but you'll see.
