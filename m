From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pgvecto-rs: 0.3.0 -> 0.4.0
Date: Thu, 21 Nov 2024 11:07:29 +0000
Message-ID: <357677.c2490816746@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677#issuecomment-2490816746
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you actually test Immich with it, btw? Is it failing to build somehow?

Haven't tested it, but it is artificially limited for up to 0.3: https://github.com/immich-app/immich/blob/6ec94f94f1e7d60c83806f775a53dc598030fc32/server/src/constants.ts#L7 (and it's at runtime, pgvecto.rs is not used during build)

Their update to 0.3.0 was just bumping this number (https://github.com/immich-app/immich/pull/11624/), so hopefully it's the same for 0.4.0.
If no one takes a look there in a few days, I can try to see if it works with 0.4.0 after bumping that.
