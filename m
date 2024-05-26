From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 05:11:47 +0000
Message-ID: <306616.c2132069315@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2132069315
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the commit to separate reformatting, adding the update script, and adding the test.
Having it all in 1 commit makes it more difficult to track in history and understand what was done.
