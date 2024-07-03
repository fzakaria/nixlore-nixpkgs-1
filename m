From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: 2024.01 -> 2024.05
Date: Wed, 03 Jul 2024 11:04:42 +0000
Message-ID: <292574.c2205812649@nixpkgs.nixlore.dev>
In-Reply-To: <292574@nixpkgs.nixlore.dev>
References: <292574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292574#issuecomment-2205812649
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zef` failure was maybe caused by `moarvm` being independently bumped from `rakudo` and `nqp`. I'm thinking we should disable the auto updater here
