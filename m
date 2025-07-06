From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: avoid dev dependencies for depending binaries
Date: Sun, 06 Jul 2025 10:42:38 +0000
Message-ID: <417080.c3041304835@nixpkgs.nixlore.dev>
In-Reply-To: <417080@nixpkgs.nixlore.dev>
References: <417080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417080#issuecomment-3041304835
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cmake files as they point to the old header location.
