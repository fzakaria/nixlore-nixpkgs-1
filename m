From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Arcan updates
Date: Fri, 07 Jun 2024 23:05:35 +0000
Message-ID: <310831.c2155676284@nixpkgs.nixlore.dev>
In-Reply-To: <310831@nixpkgs.nixlore.dev>
References: <310831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310831#issuecomment-2155676284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, first, debugging is not a thing everyone will be interested. 
Second, ideally debugging will not affect the regular usage.

Third, let's suppose the Arcan devs require Tracy support in order to send a complete bug report.
Then it looks clear to me that Tracy without Libunwind is not acceptable.

I will ask upstream on Discord before taking any extra action.
As a "workaround", I will try the upstream Tracy as before.
