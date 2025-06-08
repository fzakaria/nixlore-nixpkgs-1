From: "Tibso" <Tibso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sun, 08 Jun 2025 13:15:17 +0000
Message-ID: <405548.c2954073487@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-2954073487
X-GitHub-Login: Tibso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay now we have the tests running and passing except on `minecraft-resource-pack`. I disabled those tests because the dev told me they were broken for that one module.

I asked for help on our Discord server to add the tests. @langsjo discovered that the reason I was having issues was because the modules I fetched from PyPI didn’t include any tests. The solution was to use `fetchFromGitHub` instead of `fetchPypi` to get the modules with the test files included... So basically like on the older PR...

I sincerely hope this PR is ready to go now.
Let me know. = )
