From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] html2text, wavpack, pinentry_mac, dosfstools: fix build with gettext 0.24.1+
Date: Fri, 27 Jun 2025 09:53:55 +0000
Message-ID: <419316.c3012412855@nixpkgs.nixlore.dev>
In-Reply-To: <419316@nixpkgs.nixlore.dev>
References: <419316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419316#issuecomment-3012412855
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I still feel that such a hammer is necessary for now, as I'm not at all sure how many packages could be broken by the gettext bump (given that we've already identified six, and the staging-next iteration hasn't even begun)...

I really think we'll spend more time with this approach overall, once we take into account that we're going to be cleaning these up forever because it won't be obvious when they're no longer necessary, whereas with patches it's much more likely that things will get cleaned up as they become obsolete because the patch will no longer apply.
