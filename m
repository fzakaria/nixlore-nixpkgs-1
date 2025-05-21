From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i18n: Add charset related settings
Date: Wed, 21 May 2025 11:55:43 +0000
Message-ID: <408307.c2897671988@nixpkgs.nixlore.dev>
In-Reply-To: <408307@nixpkgs.nixlore.dev>
References: <408307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408307#issuecomment-2897671988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice example. It correctly fails (build, not eval) with:

Can we easily let that fail with an assertion?

> Needs a changelog entry (i18n.extraLocales usage changed).

I think that was missed. I needed to dig a little to know that I needed to remove .UTF-8 from my extraLocaleSettings or add a /UTF-8
