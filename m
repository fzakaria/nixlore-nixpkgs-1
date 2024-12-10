From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblouis: 3.31.0 -> 3.32.0
Date: Tue, 10 Dec 2024 04:57:53 +0000
Message-ID: <361909.r2490973322@nixpkgs.nixlore.dev>
In-Reply-To: <361909@nixpkgs.nixlore.dev>
References: <361909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361909#pullrequestreview-2490973322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes look okay.

Backporting because of

> Fix a memory problem in the getTable function. Thanks to the oss-fuzz project for reporting and to Christian Egli for fixing it.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
