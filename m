From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.6.0 -> 4.8.7.2
Date: Sun, 15 Jun 2025 14:38:18 +0000
Message-ID: <409251.r2929674552@nixpkgs.nixlore.dev>
In-Reply-To: <409251@nixpkgs.nixlore.dev>
References: <409251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409251#pullrequestreview-2929674552
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove the vendored openssl copy at `/build/source/service/server/../../client/3rd-prebuilt/3rd-prebuilt/openssl//linux/x86_64/libcrypto.a`
