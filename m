From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: enable ktls support by default
Date: Sun, 31 Dec 2023 20:30:59 +0000
Message-ID: <277936.r1799690114@nixpkgs.nixlore.dev>
In-Reply-To: <277936@nixpkgs.nixlore.dev>
References: <277936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277936#pullrequestreview-1799690114
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please guard `kTLS` module activation behind kernel >= 4.17.

Also, it does not make sense to me to put the kTLS module _inside_ the hardened profile, it should go inside the NGINX module.
