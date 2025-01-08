From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-cmd: init at 0.2a0
Date: Wed, 08 Jan 2025 15:21:01 +0000
Message-ID: <359379.c2577939666@nixpkgs.nixlore.dev>
In-Reply-To: <359379@nixpkgs.nixlore.dev>
References: <359379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359379#issuecomment-2577939666
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @GaetanLepage, I've resolved all the issues you've mentioned. I've also added a [patch that I upstreamed](https://github.com/simonw/llm-cmd/pull/18) to fix a failing test when using a recent `llm` version. I don't know if we prefer having a patch for the test or disabling the test, so let me know if we prefer disabling the test instead.
