From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luwen: init at 0.7.13
Date: Tue, 08 Jul 2025 21:21:24 +0000
Message-ID: <422620.r2999134123@nixpkgs.nixlore.dev>
In-Reply-To: <422620@nixpkgs.nixlore.dev>
References: <422620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422620#pullrequestreview-2999134123
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So, very nice derivation, but Rust libraries aren't actually individually packaged in Nixpkgs.

If there is a program that relies in this library, it will automatically pull it down and use it correctly.

Reviewed-by: ethancedwards8 <ethancedwards8@users.noreply.github.com>
