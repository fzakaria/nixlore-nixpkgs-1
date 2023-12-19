From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vit: 2.2.0 -> 2.3.2
Date: Tue, 19 Dec 2023 00:48:45 +0000
Message-ID: <275133.c1861923787@nixpkgs.nixlore.dev>
In-Reply-To: <275133@nixpkgs.nixlore.dev>
References: <275133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275133#issuecomment-1861923787
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kmjayadeep if you didn't catch it, `ofborg` is complaining that you've opened your PR against a read-only mirror. You should more or less always open your PRs against the `master` branch; if it turns out your PR will result in tons of packages being rebuilt, you may need to rebase your PR onto the `staging` branch.

In this case, I'd start by rebasing your branch onto `master` and go from there!
