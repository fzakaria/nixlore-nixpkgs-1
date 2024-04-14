From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.json5: Disable hypothesis
Date: Sun, 14 Apr 2024 11:15:14 +0000
Message-ID: <303252.r1999554273@nixpkgs.nixlore.dev>
In-Reply-To: <303252@nixpkgs.nixlore.dev>
References: <303252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303252#pullrequestreview-1999554273
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* `hypothesis` should be removed from the function parameters (line 3).
* I suggest to change commit message prefix from `python310Packages.json5` to `python3Packages.json5`

Otherwise I am OK with this change. According my test this PR removes only one test (number of tests went down from 68 to 67).
