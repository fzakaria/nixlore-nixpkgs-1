From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Wed, 24 Apr 2024 13:43:19 +0000
Message-ID: <306372.c2074985518@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2074985518
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this kind of setting should be done at the system level at your configuration instead of by application...

Hm, upon rethinking it, I think I agree with @thiagokokada overall here. I didn't know (I don't use Java GUIs much anymore except Moneydance), but a user can set `_JAVA_OPTIONS` in the environment on NixOS and [get this kind of behavior globally](https://nixos.wiki/wiki/Java#Better_font_rendering).

@philiptaron Could you whittle this PR down to just the version upgrade for now? Sound reasonable?
