From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pleroma: 2.6.3 -> 2.7.0
Date: Wed, 25 Sep 2024 17:16:36 +0000
Message-ID: <333283.c2374694299@nixpkgs.nixlore.dev>
In-Reply-To: <333283@nixpkgs.nixlore.dev>
References: <333283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333283#issuecomment-2374694299
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ (haven't tried yet because of dependency foo) that `prometheus_phoenix` fails because https://github.com/deadtrickster/prometheus-phoenix/pull/19/files is not merged. The library is kinda unmaintained and seems incompatible with modern phoenix?
