From: "WellDocumentedProject" <WellDocumentedProject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Thu, 26 Nov 2026 21:43:59 +0000
Message-ID: <415116.c7204007023@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-7204007023
X-GitHub-Login: WellDocumentedProject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks.
I know this is an old issue by now but if nobody has realized new Invidious instances using the NixOS options now cannot play videos at all as Invidious Companion is a required component.

I haven't checked aswell but its terrible timing as Deno has basically been deprecated so it's a waiting game for the Invidious team to port the companion app to a new language/framework. (Edit: https://github.com/iv-org/invidious-companion/issues/390)

As of current it appears the only option to get Invidious working is to either use nix docker containers or manually run the deno project as shown above.
