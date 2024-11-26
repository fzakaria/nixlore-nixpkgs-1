From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit: fix meta hooks
Date: Tue, 26 Nov 2024 18:19:40 +0000
Message-ID: <306444.c2501638383@nixpkgs.nixlore.dev>
In-Reply-To: <306444@nixpkgs.nixlore.dev>
References: <306444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306444#issuecomment-2501638383
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `identify` -> `pytestCheckHook` propagated dependency fixed `python312Packages.asteroid-filterbanks`, but `python311.asteroid-filterbanks` was still broken because of propagated dependencies from python 312.

I removed the dependency on `pre-commit` altogether for now.
