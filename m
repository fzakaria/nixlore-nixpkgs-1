From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cataclysm-bn-git: init at 551c7279dafe1d283c3ef2779cb335b855e6bc59
Date: Thu, 22 May 2025 14:48:01 +0000
Message-ID: <350460.r2861465921@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460#pullrequestreview-2861465921
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You will need to run the new file through the formatter to satisfy the checks (sorry, the neighboring files were not formatted yet when you opened the PR, so they were not a good example of the current standard). See the [formatting section of CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting) for how to.

Also, please squash down the commits to ideally just two:

1. maintainers: add caryoscelus
2. cataclysm-bn-git: init at 0.8.0-unstable-2025-05-17

in this order
