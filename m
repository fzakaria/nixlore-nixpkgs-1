From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: "KDE6" prep, part 1
Date: Mon, 04 Dec 2023 14:47:47 +0000
Message-ID: <271444.c1838798502@nixpkgs.nixlore.dev>
In-Reply-To: <271444@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444#issuecomment-1838798502
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AppStream breaks like all of Pantheon

:ok_hand: :upside_down_face: 

I tried building `nixosTests.pantheon` on https://github.com/K900/nixpkgs/commit/4c0948c0246acae4f7e744c0d69f3ae1575189d9, so far the ~~2~~ 3 failures for me are:

- pantheon.switchboard-plug-about: fix in https://github.com/NixOS/nixpkgs/pull/272049
- pantheon.appcenter: assume we do need to land appstream 1.0 I am fine to point src.rev to https://github.com/elementary/appcenter/commit/d93e135a0b0c9a6e0fbad18fe90d46425823a42c
- pantheon.elementary-feedback: ..., point src.rev to https://github.com/elementary/feedback/pull/102/commits/037b20328f5200a0dac25e6835c0c3f8a7c36f39
