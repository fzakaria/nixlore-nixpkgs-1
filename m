From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Tue, 08 Oct 2024 23:05:31 +0000
Message-ID: <344216.c2400965793@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2400965793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1781965008 really needs to be added as tests, because those `wrapped` and `type` attributes aren't needed and actually break it :sweat_smile:. `lib/tests/modules.sh` would be a good entry-point for testing that.
