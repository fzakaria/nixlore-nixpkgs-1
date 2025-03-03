From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependency-track: stop bundling frontend in jar
Date: Mon, 03 Mar 2025 18:41:27 +0000
Message-ID: <386408.r2654948828@nixpkgs.nixlore.dev>
In-Reply-To: <386408@nixpkgs.nixlore.dev>
References: <386408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386408#pullrequestreview-2654948828
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Thanks for fixing the test. I couldn't spot an OOM message or warning but didn't try to run with more memory. Works for me now.

Reviewed-by: snue <snue@users.noreply.github.com>
