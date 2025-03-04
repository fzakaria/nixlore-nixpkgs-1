From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: Implemented configuration verification
Date: Tue, 04 Mar 2025 14:14:19 +0000
Message-ID: <322035.c2697784050@nixpkgs.nixlore.dev>
In-Reply-To: <322035@nixpkgs.nixlore.dev>
References: <322035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322035#issuecomment-2697784050
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpds @derekcollison @tomberek Would it be possible to revert this PR given that it breaks multiple people's setups in multiple different ways.

I don't see a way of working around problems caused by the validation short of `disabledModules` + importing my own copy of this module.
