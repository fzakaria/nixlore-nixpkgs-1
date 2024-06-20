From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 03:04:57 +0000
Message-ID: <321076.c2179724015@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2179724015
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should add exiftool to the wrapper. Unlike other tools which are used to provide yazi functions in rust or lua codes, the only usage of exiftool is in the [default opener config](https://github.com/sxyazi/yazi/blob/1f562031f433df53a065e5315bd10ad13e43bd2f/yazi-config/preset/yazi.toml#L44). And I don't think we should add tools only in config to the wrapper, because config can and usually be changed.
