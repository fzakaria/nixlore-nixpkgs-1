From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.iconv: fix build on Darwin after the SDK update
Date: Sun, 13 Oct 2024 12:59:41 +0000
Message-ID: <348181.c2408970920@nixpkgs.nixlore.dev>
In-Reply-To: <348181@nixpkgs.nixlore.dev>
References: <348181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348181#issuecomment-2408970920
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Could you trigger a build on Darwin here?

It's finally done. I confirm that `phpExtensions.iconv` builds fine on both `x86_64-darwin` and `aarch64-darwin`.
