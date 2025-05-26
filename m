From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Mon, 26 May 2025 08:27:47 +0000
Message-ID: <362132.c2908946772@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2908946772
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lschuermann Just ran into the exact same blackbox exporter CNAME points to the hostname and then the IPv6 check fails situation from https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2629190932 with NixOS 25.05.
