From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: reduce precision to fix asin test
Date: Sun, 10 Nov 2024 04:33:31 +0000
Message-ID: <354908.r2425629035@nixpkgs.nixlore.dev>
In-Reply-To: <354908@nixpkgs.nixlore.dev>
References: <354908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354908#pullrequestreview-2425629035
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM. Float equality comparison is evil anyway.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
