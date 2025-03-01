From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.50.2 -> 1.52.0
Date: Sat, 01 Mar 2025 17:03:30 +0000
Message-ID: <386037.r2652528885@nixpkgs.nixlore.dev>
In-Reply-To: <386037@nixpkgs.nixlore.dev>
References: <386037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386037#pullrequestreview-2652528885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimmed through the [upstream diff](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/compare/1.50.2...1.52.0?expanded=1) and did not notice anything that would affect us, other than the [dhcpcanon removal](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/commit/98b124a661f0825bd6d3ffd2a15d3b6a3576261a).
