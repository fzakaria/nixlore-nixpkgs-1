From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Mon, 09 Jun 2025 06:11:52 +0000
Message-ID: <409007.c2954755499@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2954755499
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Since pyarrow is present in the pyproject.toml, I just added it in the deps. And I removed the pythonrelaxdeps for syrupy since it's not a dep anymore. Tell me how it goes.

Sounds very correct :+1:. I tested `harlequin` with `gh pr checkout` and it worked. Not sure if due to this or due to a bug in the previous revision of the PR.
