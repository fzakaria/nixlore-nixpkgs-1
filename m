From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: 0.237 -> 0.243
Date: Wed, 12 Mar 2025 15:10:02 +0000
Message-ID: <388951.c2718217299@nixpkgs.nixlore.dev>
In-Reply-To: <388951@nixpkgs.nixlore.dev>
References: <388951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388951#issuecomment-2718217299
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taranarmo, thanks, will take a look later this week. 

Have you take a look at what they are testing in `github.com/databricks/cli/libs/python`? We can at least skip `TestVenvSuccess` since we do not want `venv` any way.
