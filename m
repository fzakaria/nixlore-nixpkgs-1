From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Thu, 22 Aug 2024 16:18:12 +0000
Message-ID: <336558.c2305158277@nixpkgs.nixlore.dev>
In-Reply-To: <336558@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#issuecomment-2305158277
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgraded to 0.42.1 as 0.43.0 uses `go >= 1.22.5` which `buildGoModule` isn't up to yet
