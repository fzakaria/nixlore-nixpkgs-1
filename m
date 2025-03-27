From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions: re-add nix_2_18
Date: Thu, 27 Mar 2025 16:42:21 +0000
Message-ID: <377844.c2758705034@nixpkgs.nixlore.dev>
In-Reply-To: <377844@nixpkgs.nixlore.dev>
References: <377844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377844#issuecomment-2758705034
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, we made the experience at work that there are severe performance regressions (github.com/nixos/nix/issues/11998) with the .cache / git cache. I haven't yet tried 2.27, but I have already heard of some regressions in 2.25 and 2.26. We currently switched back to 2.18 and evaluate newer versions currently.
