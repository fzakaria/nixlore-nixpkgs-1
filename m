From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: arguments cannot be passed to compositor binaries
Date: Tue, 17 Jun 2025 17:07:39 +0000
Message-ID: <417468.c2981149940@nixpkgs.nixlore.dev>
In-Reply-To: <417468@nixpkgs.nixlore.dev>
References: <417468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417468#issuecomment-2981149940
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a reason why the option is called binPath. It's not meant to accept additional args. 

I think we can have `extraArgs` and `extraBinArgs`.

I am busy this and next week, but @kai-tub would love a PR on this.
