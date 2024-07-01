From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: remove __attrsFailEvaluation
Date: Mon, 01 Jul 2024 20:14:18 +0000
Message-ID: <323860.c2200946130@nixpkgs.nixlore.dev>
In-Reply-To: <323860@nixpkgs.nixlore.dev>
References: <323860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323860#issuecomment-2200946130
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmmm i hope i didn't screw up here, this isn't a darwin hack right?

Not that I know of... but I didn't test this on Darwin, either. It originates from https://github.com/NixOS/nixpkgs/pull/269356 which didn't look to make any Darwin-specific eval branches, so I sort of doubt it is.
