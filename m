From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 20:48:31 +0000
Message-ID: <424464.c4502515400@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4502515400
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there really any problem with migrating to the new plugins infrastructure?

@mweinelt sorry I'm having a hard time understanding people today, are you asking:
- Did we break current workflows: maybe if someone was compiling their own plugins and setting settings.Plugins.Folder already since we made `Plugins.Folder` readOnly.
- Will users have a hard time setting up plugins? No I don't think so that one seems pretty easy
- Will existing installations not using plugins change/break? No they shouldn't as the change is additive.
