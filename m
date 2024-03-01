From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: fix determination for cross-compiled nixos system
Date: Fri, 01 Mar 2024 16:15:50 +0000
Message-ID: <292487.c1973473015@nixpkgs.nixlore.dev>
In-Reply-To: <292487@nixpkgs.nixlore.dev>
References: <292487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292487#issuecomment-1973473015
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi

> Where did this isCross come from? 😅. It's way too vague like this...

From me. I don't think it is vague.

> What about other cross types, like Canadian cross?

Nixpkgs is not a compiler, so Canadian cross does not apply to it. Its configuration only has two platforms: build and host; no target.
Individual packages may well support a Canadian cross, but this isn't about individual packages.
