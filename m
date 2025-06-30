From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verso: init at 0-unstable-2025-06-15
Date: Mon, 30 Jun 2025 17:38:59 +0000
Message-ID: <418476.c3020140173@nixpkgs.nixlore.dev>
In-Reply-To: <418476@nixpkgs.nixlore.dev>
References: <418476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418476#issuecomment-3020140173
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I am still sorting out what is needed in each `buildInputs`/`nativeBuildInputs`. This is just such a huge package that it takes a while to compile. I am removing things mostly one-by-one because there are lots of downstream crate deps.
