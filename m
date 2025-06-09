From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] jq: disable failing time conversion test on 32 bit
Date: Mon, 09 Jun 2025 14:05:19 +0000
Message-ID: <415317.r2910183089@nixpkgs.nixlore.dev>
In-Reply-To: <415317@nixpkgs.nixlore.dev>
References: <415317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415317#pullrequestreview-2910183089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should do the 64‐bit `time_t` transition. This seems fine in the interim.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
