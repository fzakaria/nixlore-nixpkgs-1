From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] jetbrains: 2024.3.4 -> 2024.3.6; jetbrains: 2024.3 -> 2024.3.6; jetbrains.plugins: update
Date: Mon, 31 Mar 2025 11:42:24 +0000
Message-ID: <389208.c2765973870@nixpkgs.nixlore.dev>
In-Reply-To: <389208@nixpkgs.nixlore.dev>
References: <389208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389208#issuecomment-2765973870
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the diff of this PR and the PRs it tried to backport. There are multiple commits missing which updated the `plugins.json` file. I don't know how that could happen. Probably while I had to rebase some commits slipped through. Now that I know what is the culprit, I want to include these commits in my current backport PR and get a working state again. I will test with the combinations that I heard now and want to verify that this then indeed builds.
I want to apologize again for messing that up. In the future I want to include more manual testing in my backporting efforts and perhaps even join forces for some nixos tests which would help in automated manner.
