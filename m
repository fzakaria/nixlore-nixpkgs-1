From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Sun, 07 Jul 2024 17:28:39 +0000
Message-ID: <289473.c2212516447@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-2212516447
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a bigger problem.
The assertion for non-sqlite database backends prevents us from being able to use anything besides sqlite. We're effectively softlocked into sqlite because we can't state that a data folder exists.
