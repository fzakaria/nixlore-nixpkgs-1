From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noti: Migrate to by-name
Date: Wed, 23 Apr 2025 07:57:36 +0000
Message-ID: <400874.r2786322643@nixpkgs.nixlore.dev>
In-Reply-To: <400874@nixpkgs.nixlore.dev>
References: <400874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400874#pullrequestreview-2786322643
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great! Can you also change `rev` for `tag`?

The build fails on darwin due to the `TestLatestRelease` (httptest operation not permitted)

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
