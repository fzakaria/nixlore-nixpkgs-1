From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] speechd: introduce minimal variant, use it everywhere, inject big variant impurely
Date: Sun, 28 Jul 2024 11:22:12 +0000
Message-ID: <329658.c2254481493@nixpkgs.nixlore.dev>
In-Reply-To: <329658@nixpkgs.nixlore.dev>
References: <329658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329658#issuecomment-2254481493
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is conceptually a service, it's just started weird currently. The upcoming next release will be a proper systemd socket activated thing.
