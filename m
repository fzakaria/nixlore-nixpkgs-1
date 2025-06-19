From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Thu, 19 Jun 2025 16:02:29 +0000
Message-ID: <417794.c2988589093@nixpkgs.nixlore.dev>
In-Reply-To: <417794@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#issuecomment-2988589093
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jherland failure on aarch64-linux

Thanks for notifying. I added `meta.platforms = lib.platforms.x86_64;` now, as this project if x86_64-only. Is that the appropriate way to limit the platforms supported by this package?
