From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: Make static linking possible
Date: Tue, 23 Apr 2024 09:27:25 +0000
Message-ID: <304772.c2071838495@nixpkgs.nixlore.dev>
In-Reply-To: <304772@nixpkgs.nixlore.dev>
References: <304772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304772#issuecomment-2071838495
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I just confirmed: It's the presence of the `dontDisableStatic` env var that changes the store hash. That's unavoidable though.
