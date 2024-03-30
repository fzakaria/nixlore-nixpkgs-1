From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use `substitute` rather than `substituteAll`
Date: Sat, 30 Mar 2024 20:03:26 +0000
Message-ID: <300308.r1970052879@nixpkgs.nixlore.dev>
In-Reply-To: <300308@nixpkgs.nixlore.dev>
References: <300308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300308#pullrequestreview-1970052879
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- :heavy_check_mark: No other variables captured in the script template. Checked with regex `@[a-zA-Z]`.
- :heavy_check_mark: Tests pass

Reviewed-by: roberth <roberth@users.noreply.github.com>
