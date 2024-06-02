From: "shuniki" <shuniki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 2ship2harkinian
Date: Sun, 02 Jun 2024 05:26:59 +0000
Message-ID: <316326.c2143704342@nixpkgs.nixlore.dev>
In-Reply-To: <316326@nixpkgs.nixlore.dev>
References: <316326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316326#issuecomment-2143704342
X-GitHub-Login: shuniki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My initial experiences were exactly what both prior comments described. Identical audio glitches and crash when building manually; flawless execution with the prebuilt appimage and appimage-run. Obviously I'd prefer to get the former working as well as the latter, but at least we know it is capable of running at all under the right conditions. We just need to figure out what exactly those conditions are.

It may have something to do with the software they're using. For example they use OpenGL for rendering, so digging into what they use for audio and then tinkering with it might help. I can't remember it off the top of my head, but it's certainly in the context menu if you emulate majora.
