From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Mon, 09 Sep 2024 08:03:21 +0000
Message-ID: <328873.r2289124827@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#pullrequestreview-2289124827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make a very small opinionated change request. I think this is a good place where using `lib.optionals` makes more sense than using `lib.optional`.
