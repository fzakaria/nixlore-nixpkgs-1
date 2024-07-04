From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-local: init at 0.18.2
Date: Thu, 04 Jul 2024 10:59:19 +0000
Message-ID: <323981.r2158649286@nixpkgs.nixlore.dev>
In-Reply-To: <323981@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981#pullrequestreview-2158649286
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> - Can’t run pytestCheckHook because the tests are integration tests and expect localstack to be present, which in turn expects docker to be running.
> - There is no pythonImportsCheck because the package only outputs a binary: tflocal

Could you please leave the comments for this along with `doCheck = false` and `dontUsePythonImportsCheck = true`?

Besides this, lgtm.

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
