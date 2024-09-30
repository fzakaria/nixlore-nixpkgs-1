From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: tmpfiles.rules -> tmpfiles.settings
Date: Mon, 30 Sep 2024 17:36:38 +0000
Message-ID: <343796.c2383788768@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796#issuecomment-2383788768
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I'm not sure I fully understand your reasoning. Is it because more widespread of `systemd.tmpfiles.settings` will lead to more people looking it up, resulting in more time and confusion spent on the `<name>.<name>.<name>` issue by a larger amount of people?

I still think using attrs is an improvement due to ease of overriding and being able to address the option values. But I'd also be okay with drafting until the `<name>.<name>.<name>` issue is solved.
