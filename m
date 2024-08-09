From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 19:21:26 +0000
Message-ID: <332229.c2278597688@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278597688
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I have `services.envfs` enabled, which is why I could not catch this bug.

(envfs, provides a `/bin/bash`)
