From: "Firflei" <Firflei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] immich: 1.132.3 -> 1.133.1
Date: Wed, 28 May 2025 19:21:27 +0000
Message-ID: <410948.c2917373892@nixpkgs.nixlore.dev>
In-Reply-To: <410948@nixpkgs.nixlore.dev>
References: <410948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410948#issuecomment-2917373892
X-GitHub-Login: Firflei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on Apple devices, to my knowledge, it is not easily possible to select the version of the client app. You either get the latest one or have to disable automatic updates globally (even then you can only ever update to the latest release when you do update manually). The only workaround I can think of is getting a payed Apple Developer account and building specific, matching versions of the app yourself to gain full control. As a result, there is an incentive to keep the Immich server updated to the latest release.

That said, it is unclear to me whether this qualifies it for backporting breaking changes, since it is the server to a client app which would break – unlike the other, reverse examples mentioned in the policy.

> In addition, major package version updates with breaking changes are also acceptable for:
> ✔️ Services that would fail without up-to-date client software, such as spotify, steam, and discord

Though this backport specifically concerns a minor revision, so according to my understanding it falls under this clause:

> [...] examples of backwards-compatible changes that are okay to backport:
> - Minor versions with new functionality, but no breaking changes

---

P.S.: Just boarded the Nix train 👋 

(so take everything I say with a grain of salt / let me know if this is not the place to discuss the topic!)
