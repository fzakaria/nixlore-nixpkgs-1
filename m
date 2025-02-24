From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-panel-colorizer: fix presets not being listed
Date: Mon, 24 Feb 2025 23:57:48 +0000
Message-ID: <383192.c2679974173@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192#issuecomment-2679974173
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, also a `gdbus` reference is also found, should we replace this?
> 
> https://github.com/luisbocanegra/plasma-panel-colorizer/blob/ace313c26e41abcb403e2122884b03cf2f1b4fa4/package/contents/ui/DBusFallback.qml#L19

AFAIK gdbus is only a callback
