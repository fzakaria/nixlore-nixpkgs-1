From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: allow the use of a token file
Date: Wed, 09 Apr 2025 17:59:11 +0000
Message-ID: <392769.c2790525514@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769#issuecomment-2790525514
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be simpler for you to just set the `token` input to the result of `lib.readFile` in your flake?

I think this would even result in the same build output. So any solution that removes the token from the store will also work with the token parameter.
