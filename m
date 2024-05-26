From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 15:21:07 +0000
Message-ID: <306616.c2132257452@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2132257452
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinidoge I split it into 2 commits. For the review, please ignore the first one since it only contains formatting changes. I hope this helps reviewers and we can get this merged.
I didn't add an extra commit for the version tests for pragmatic reasons. The test changes are minimal, and having only one commit makes it easier to modify the commit again if more changes are requested.
