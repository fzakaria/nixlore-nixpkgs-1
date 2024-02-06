From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter313/flutter316: Fix aarch64-darwin
Date: Tue, 06 Feb 2024 21:50:13 +0000
Message-ID: <286750.c1930809387@nixpkgs.nixlore.dev>
In-Reply-To: <286750@nixpkgs.nixlore.dev>
References: <286750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286750#issuecomment-1930809387
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin needs to be added to `meta.platforms` in `flutter/flutter.nix`.
