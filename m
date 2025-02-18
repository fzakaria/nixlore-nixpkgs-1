From: "Dillonb" <Dillonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.32.4 -> 0.33.93, add Bicep.LangServer
Date: Tue, 18 Feb 2025 17:52:53 +0000
Message-ID: <382993.c2666466244@nixpkgs.nixlore.dev>
In-Reply-To: <382993@nixpkgs.nixlore.dev>
References: <382993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382993#issuecomment-2666466244
X-GitHub-Login: Dillonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I just built this on Linux arm64 and it worked.~~

Nevermind, I was building the wrong version. It's broken on arm64 Linux, I'll take a look at fixing this later. It looks like the protobuf compiler is what's failing.
