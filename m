From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard fails with useNetworkd = true if ipv6 is disabled
Date: Sun, 20 Apr 2025 12:04:32 +0000
Message-ID: <367370.c2817139045@nixpkgs.nixlore.dev>
In-Reply-To: <367370@nixpkgs.nixlore.dev>
References: <367370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367370#issuecomment-2817139045
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `fwMark` option is broken with `networkd`: type mismatch.
