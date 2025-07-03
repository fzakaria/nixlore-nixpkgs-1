From: "interdependence" <interdependence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add openssh to PATH, refactor
Date: Thu, 03 Jul 2025 20:53:05 +0000
Message-ID: <422189.c3033616173@nixpkgs.nixlore.dev>
In-Reply-To: <422189@nixpkgs.nixlore.dev>
References: <422189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422189#issuecomment-3033616173
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this will not fix https://github.com/NixOS/nixpkgs/issues/422004. Backrest can use its own managed version of restic at runtime.

I have opened https://github.com/NixOS/nixpkgs/pull/422221 which essentially does the same thing but to backrest directly.
