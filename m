From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalonia: 11.0.11 -> 11.3.2
Date: Mon, 07 Jul 2025 07:58:18 +0000
Message-ID: <423073.r2992629876@nixpkgs.nixlore.dev>
In-Reply-To: <423073@nixpkgs.nixlore.dev>
References: <423073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423073#pullrequestreview-2992629876
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Changes look good but someone more experienced should also review it

I tried to test it with `nexusmods-app` where I uncommented [avalonia](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ne/nexusmods-app/package.nix#L47), but it still used version 11.3.0.0 instead of this package, I'm not sure how to test it :/

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
