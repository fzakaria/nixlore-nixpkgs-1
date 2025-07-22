From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Tue, 22 Jul 2025 15:11:04 +0000
Message-ID: <420698.c3103286320@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3103286320
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to `7.5.1` (changelogs: [7.5.0](https://github.com/Jeffser/Alpaca/releases/tag/7.5.0) and [7.5.1](https://github.com/Jeffser/Alpaca/releases/tag/7.5.1)) and added `libportal` as a new required runtime dependency.
I tested the new features aside from the `spotify` controller tool (I do not use spotify).

The audio problem is still present and I haven't figured out why (works fine with the flatpak package).
Considering that the current package we have on nixpkgs doesn't even have working TTS, should we consider this a blocker for this PR?
