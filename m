From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sourcehut.*: update
Date: Fri, 09 May 2025 08:41:27 +0000
Message-ID: <404203.c2865686886@nixpkgs.nixlore.dev>
In-Reply-To: <404203@nixpkgs.nixlore.dev>
References: <404203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2865686886
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with `goModules` overrides, would using them be simpler than individual patches?

I'm not really familiar with that either, but in this specific case it wouldn't really things simpler, TBH.

But yes, I think every service would need that patch for completeness, unfortunately.

In any case, I can confirm that the current patches fix the above mentioned failure w.r.t Redis.
