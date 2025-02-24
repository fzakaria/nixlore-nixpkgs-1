From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-panel-colorizer: fix presets not being listed
Date: Mon, 24 Feb 2025 23:49:58 +0000
Message-ID: <383192.r2638728342@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192#pullrequestreview-2638728342
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, also a `gdbus` reference is also found, should we replace this?

https://github.com/luisbocanegra/plasma-panel-colorizer/blob/ace313c26e41abcb403e2122884b03cf2f1b4fa4/package/contents/ui/DBusFallback.qml#L19

Reviewed-by: ShadowRZ <ShadowRZ@users.noreply.github.com>
