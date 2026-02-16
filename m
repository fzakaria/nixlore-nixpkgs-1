From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 12.2.0 -> 12.3.2
Date: Mon, 16 Feb 2026 02:45:50 +0000
Message-ID: <405477.r3806355003@nixpkgs.nixlore.dev>
In-Reply-To: <405477@nixpkgs.nixlore.dev>
References: <405477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405477#pullrequestreview-3806355003
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We need to wait for fixes for https://gitlab.com/scarpetta/pdfmixtool/-/issues/101 and pdfslicer.

The former is fixed by https://github.com/NixOS/nixpkgs/pull/490890.
I don't think it's reasonable to wait for a fix for the latter as https://github.com/junrrein/pdfslicer hasn't seen a commit in over five years. I think https://github.com/pdfarranger/pdfarranger is a good alternative.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
