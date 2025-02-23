From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.16.0 -> 0.17.0
Date: Sun, 23 Feb 2025 14:52:27 +0000
Message-ID: <368944.c2676904718@nixpkgs.nixlore.dev>
In-Reply-To: <368944@nixpkgs.nixlore.dev>
References: <368944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368944#issuecomment-2676904718
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Veloren is broken on the latest rust toolchain due to vek: https://github.com/yoanlcq/vek/issues/96.
It's not possible to update it until they fix that.
