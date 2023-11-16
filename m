From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: add onlyBin
Date: Thu, 16 Nov 2023 01:07:58 +0000
Message-ID: <266544.r1733320816@nixpkgs.nixlore.dev>
In-Reply-To: <266544@nixpkgs.nixlore.dev>
References: <266544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266544#pullrequestreview-1733320816
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `onlyBin` builder looks good to me implementation-wise and it helps with Python stuff! (e.g. `desktopToDarwinBundle` setup hook not working with packages that rely on a non-default Python, which I want to use this trivial builder to fix)

I think someone with more authority/knowledge over our trivial builders should review this more authoritatively, however, before merge

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
