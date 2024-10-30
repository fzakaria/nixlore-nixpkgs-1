From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Wed, 30 Oct 2024 02:35:04 +0000
Message-ID: <320264.c2445699170@nixpkgs.nixlore.dev>
In-Reply-To: <320264@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#issuecomment-2445699170
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are no merge conflicts, why rebase?

You had performed a fast-forward merge commit, which is not how Nixpkgs prefers to have PRs keep up with `master`. Instead, a `git pull --rebase` is the preferred way.
