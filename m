From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.freon: fix patch
Date: Thu, 23 Nov 2023 12:22:25 +0000
Message-ID: <269217.c1824341266@nixpkgs.nixlore.dev>
In-Reply-To: <269217@nixpkgs.nixlore.dev>
References: <269217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269217#issuecomment-1824341266
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passthru tests are expected to fail currently, because it always tests all extensions and there are still some broken ones due to my last fuckup (I'll try to make the tests more specialized in the future, but this is difficult because I don't want to run 1000 VM tests for testing 1000 extensions)
