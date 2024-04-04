From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Thu, 04 Apr 2024 13:22:23 +0000
Message-ID: <299031.c2037213374@nixpkgs.nixlore.dev>
In-Reply-To: <299031@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#issuecomment-2037213374
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xdg-utils was used in the chromium shell wrapper. It's not used in the chromium build itself.

Ah, so my information was outdated. `xdg-utils` cross-compilation is no longer marked as broken since #246954. I did not notice that. See #225112 and #225114 for context.

That's good to know.

> I can check if #298515 fixes the issue.

Would be cool if you could report back when you find some time and compute for this :)


> There should be enough engineering capacity in the ghaf project to also ensure in future that cross-compilation will continue to work for chromium.

What is the /graf project/ you are referring to?
