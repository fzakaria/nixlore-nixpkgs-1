From: "Azd325" <Azd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: replace the bundled ruff binary
Date: Tue, 25 Feb 2025 07:54:04 +0000
Message-ID: <384869.c2681005906@nixpkgs.nixlore.dev>
In-Reply-To: <384869@nixpkgs.nixlore.dev>
References: <384869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384869#issuecomment-2681005906
X-GitHub-Login: Azd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it using the shipped version or the version found in the path ?

https://docs.astral.sh/ruff/editors/settings/#importstrategy

`fromEnvironment` finds Ruff in the environment, falling back to the bundled version
