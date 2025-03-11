From: "joyfulcat" <joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Tue, 11 Mar 2025 14:19:14 +0000
Message-ID: <388679.c2714488605@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#issuecomment-2714488605
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disabling [RLBox sandboxing](https://hacks.mozilla.org/2021/12/webassembly-and-back-again-fine-grained-sandboxing-in-firefox-95/) is a surprising red flag IMO. [BrowserWorks/Waterfox@2d4e2b4](https://github.com/BrowserWorks/Waterfox/commit/2d4e2b4a302b80e71f612d81d118f38d8af0135b)

Kinda surprising indeed, all things considered firefox already having worse sandboxing, objectively speaking, than chromium. Can't find any mention for the rationale behind this, and I'm not familiar with the codebase either, so maybe it would be worth tagging the contributor or opening an issue on their gh?

> Also, this should likely be `waterfox-bin` to indicate it is not a source build.

This sounds reasonable, but looking into it seems like using the `meta.sourceProvenance` directly in favor of naming schemes with `-bin` is preferred, as noted in this older [mullvad-browser PR](https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1506140436). 

Regardless, for now I will add the section and we can wait for others to chime in, I'm happy to comply with either option community agrees on.
