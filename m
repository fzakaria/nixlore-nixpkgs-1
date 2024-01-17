From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openai: 1.7.1 -> 1.9.0
Date: Wed, 17 Jan 2024 20:50:08 +0000
Message-ID: <281620.c1896665922@nixpkgs.nixlore.dev>
In-Reply-To: <281620@nixpkgs.nixlore.dev>
References: <281620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281620#issuecomment-1896665922
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be good to merge. Notes on dependency build failures:

* `checkov` fails Darwin due to unrelated build failure from `igraph`.
* `open-interpreter` fails for unrelated reasons, fixed and updated here #281627.
* `llm` and `shell-genie` both fail because they don't support `openai` >= 1.0.0.
