From: "gentlegiantJGC" <gentlegiantJGC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Tue, 08 Jul 2025 12:27:16 +0000
Message-ID: <405548.c3048746465@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3048746465
X-GitHub-Login: gentlegiantJGC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for this being such a pain. I am not a legal expert and licenses make my head hurt.

> Looks like they started using `CLAassistant` since [Amulet-Team/Amulet-Map-Editor#530](https://github.com/Amulet-Team/Amulet-Map-Editor/pull/530) though (May 2022)

Correct. Newer contributions are not an issue.

> there exist some changes prior that are not "MIT-able", most notably [ALTB0ne](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=ALTB0ne)'s (translations) and [naor2013](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=naor2013)'s (a couple minor features) ...

The advice from my boss (and sponsor of the project) was that contributions to a repository without a license inherit the default license which may be a misunderstanding of [section D6](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#6-contributions-under-repository-license) of the terms of service.

I think until we can sort out the license issues your simplest solution is to list it under `lib.licenses.unfree`

It is also worth noting that I have been working on a large rewrite of a lot of these libraries so the default branch may not be the version you are using and may contain a license where the old one does not.
