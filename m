From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{boinc,guix}: Use exec to start the payload binary of the service
Date: Fri, 10 May 2024 19:07:56 +0000
Message-ID: <297526.c2105132992@nixpkgs.nixlore.dev>
In-Reply-To: <297526@nixpkgs.nixlore.dev>
References: <297526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297526#issuecomment-2105132992
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's because of that path option that sets up PATH for the service

What do you mean by that? Which path option? And which of the two modules are you talking about? Both?

> and for services that take multiple lines

Ok but two of the four scripts you changed only have one line, so let's use `ExecStart` for those. The other two are fine with me.
