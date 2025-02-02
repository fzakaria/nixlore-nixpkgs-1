From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Still laggy on nixos
Date: Sun, 02 Feb 2025 14:52:59 +0000
Message-ID: <378829.c2629428137@nixpkgs.nixlore.dev>
In-Reply-To: <378829@nixpkgs.nixlore.dev>
References: <378829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378829#issuecomment-2629428137
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The issue you linked describes it *crashing* which to me is a very different thing from lagging. It's also over 8 months old (which is a lot of time by Vencord/Vesktop standards), and to me that makes it improbable that the issue is related to what you're observing.

2. By default the Vesktop package allows for manual updates. You would need to manually override it via `vesktop.override { withSystemVencord = true; }` in order to use the Vencord packaged in Nixpkgs and therefore disable manual updates.

3. We couldn't really do anything without concrete reproduction steps. Which Vencord commit are you on? Which graphics drivers are you using (since the attached logs hint at a graphics issue)? How does the "lag" manifest?
