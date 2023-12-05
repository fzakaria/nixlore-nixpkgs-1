From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.6.1 -> 3.6.4
Date: Tue, 05 Dec 2023 15:01:40 +0000
Message-ID: <272095.c1840969769@nixpkgs.nixlore.dev>
In-Reply-To: <272095@nixpkgs.nixlore.dev>
References: <272095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272095#issuecomment-1840969769
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, 3.6.4 is out which fixes the test failure. We may need to disable the `history_races` test, as that seems to be flakey for me, but the unicode test is fixed.
