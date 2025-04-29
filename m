From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devbox: 0.14.0 -> 0.14.2
Date: Tue, 29 Apr 2025 04:27:14 +0000
Message-ID: <402615.c2837416785@nixpkgs.nixlore.dev>
In-Reply-To: <402615@nixpkgs.nixlore.dev>
References: <402615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402615#issuecomment-2837416785
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the tooling around buildGoModule is using 1.23 on my machines, the tool section of go.mod is new in 1.24. I can't seem to use buildGo124Module for devbox.
