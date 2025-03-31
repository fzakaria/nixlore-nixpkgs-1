From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Mon, 31 Mar 2025 20:41:26 +0000
Message-ID: <393885.c2767350876@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2767350876
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why the labeler adds and removes the "red" label for rebuilds. I'd of course rather post this PR against master but it's not clear if this PR is allowed there.

Currently, the tags are saying 101-500 rebuilds per platform. This is still acceptable for `master`.
