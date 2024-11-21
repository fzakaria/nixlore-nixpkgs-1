From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: python3 -> python311
Date: Thu, 21 Nov 2024 22:29:28 +0000
Message-ID: <357355.r2452900193@nixpkgs.nixlore.dev>
In-Reply-To: <357355@nixpkgs.nixlore.dev>
References: <357355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357355#pullrequestreview-2452900193
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Might be better to do this then revert when upstream resolves python312 support for gsutil.

Could reproduce the issue and confirm this workaround on a workplace private repository.

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
