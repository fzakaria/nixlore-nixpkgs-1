From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Tue, 26 Aug 2025 13:11:38 +0000
Message-ID: <420698.c3224124059@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3224124059
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to `7.7.5` https://github.com/Jeffser/Alpaca/compare/7.5.5...7.7.5.

Added `python3Packages.rembg` for the new background remover tool. It seems to conflict when using a vision model, where it will describe the image instead of using the background removal tool. It works as expected on other models.
