From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zeromq` package is missing optional features provided by other distributions
Date: Wed, 28 Aug 2024 11:25:09 +0000
Message-ID: <337508.c2315052183@nixpkgs.nixlore.dev>
In-Reply-To: <337508@nixpkgs.nixlore.dev>
References: <337508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337508#issuecomment-2315052183
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About CurveZMQ, I'd say the best option is to provide an input flag as false that can be overridden by those who prefer it.

Since we depend on `libsodium` anyway I don't think there is any harm in enabling CurveZMQ by default - even without a flag. Are there negative side effects when enabling CurveZMQ?
