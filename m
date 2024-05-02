From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jikken: init at 0.7.1
Date: Thu, 02 May 2024 13:47:28 +0000
Message-ID: <305885.r2035790152@nixpkgs.nixlore.dev>
In-Reply-To: <305885@nixpkgs.nixlore.dev>
References: <305885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305885#pullrequestreview-2035790152
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, I only found a minor issue.

You may also want to add an [`updateScript`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript), to facilitate @r-ryantm's automatic update PRs
