From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Sun, 28 Apr 2024 18:23:12 +0000
Message-ID: <307459.r2027212938@nixpkgs.nixlore.dev>
In-Reply-To: <307459@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#pullrequestreview-2027212938
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice work, looks good to me!

> what I am not sure about should we use [THIRDPARTY_EXTENSIONS_PATH](https://github.com/FreshRSS/FreshRSS/blob/edge/constants.php#L61) variable? or simply copy the files into the package?

I don't have strong feelings about this, but I think `THIRDPARTY_EXTENSIONS_PATH` is the way to go since it seems to be the provided interface for configuring the extensions directory and might be more stable than the relying on the implementation detail that it falls back to the package directory.

Reviewed-by: mattchrist <mattchrist@users.noreply.github.com>
