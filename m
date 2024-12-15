From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imageio: remove useless disabled tests
Date: Sun, 15 Dec 2024 18:15:21 +0000
Message-ID: <365393.r2504634287@nixpkgs.nixlore.dev>
In-Reply-To: <365393@nixpkgs.nixlore.dev>
References: <365393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365393#pullrequestreview-2504634287
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As a non-blocking nit, it would be nice to mention in the commit message that `pytestFlagsArray = [ "-m 'not needs_internet'" ];` seems to be enough.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
