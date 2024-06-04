From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Tue, 04 Jun 2024 11:03:15 +0000
Message-ID: <316647.c2147249237@nixpkgs.nixlore.dev>
In-Reply-To: <316647@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#issuecomment-2147249237
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, that ([#316647 (comment)](https://github.com/NixOS/nixpkgs/pull/316647#issuecomment-2146587576)) failure sounds very weird. Seems like a concurrency problem in the tests? Well, but if the CI reported no issue, it means that everybody is going to get a correct package.

Usually Hydra and perhaps also ofborg are more prone to concurrency problems then normal users' machines. Worst case we'll modify things in a later PR if the build fails on Hydra. Also it's possible that it will fail on Hydra and it won't fail locally, so users may not notice this issue.

> Thank you very much for the extensive review comments, @AndersonTorres, @doronbehar!

You are welcome :).
