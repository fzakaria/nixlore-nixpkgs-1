From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: exclude question mark from derivation names
Date: Mon, 18 Mar 2024 22:07:09 +0000
Message-ID: <297042.r1944298893@nixpkgs.nixlore.dev>
In-Reply-To: <297042@nixpkgs.nixlore.dev>
References: <297042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297042#pullrequestreview-1944298893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Generally sounds okay with me, make sure to update the code's comments and add a test case, ideally mentioning which exact characters are safe for shells.
