From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:38:06 +0000
Message-ID: <353158.c2453042781@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453042781
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we could also just bump it on the release branch after branch‐off. (Edit: I guess that’s what you were proposing avoiding because of people pinning old unstable versions.)

Well my goal is two-fold:
- Never have v12 make it into 24.11 at all.
- Remove v12 from nixpkgs only after bumping it to the latest minor.

I think both are reasonable (at least on their own :D).
