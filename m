From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwlb: init at 0-unstable-2024-05-17
Date: Wed, 16 Oct 2024 21:31:49 +0000
Message-ID: <325656.c2418002849@nixpkgs.nixlore.dev>
In-Reply-To: <325656@nixpkgs.nixlore.dev>
References: <325656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325656#issuecomment-2418002849
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is that https://github.com/NixOS/nixpkgs/pull/341168 was already merged and much more up to date; also, this PR was stale.

Regarding the `config.h`, a consumer of the package can override it, *BUT* I wasn't aware that it's practically required for the program to function as expected *(sorry about that)*
