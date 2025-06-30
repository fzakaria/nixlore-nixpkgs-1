From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_20: 20.19.2 -> 20.19.3
Date: Mon, 30 Jun 2025 09:07:25 +0000
Message-ID: <421161.c3018377401@nixpkgs.nixlore.dev>
In-Reply-To: <421161@nixpkgs.nixlore.dev>
References: <421161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421161#issuecomment-3018377401
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bitwarden-cli` failure seems to be because https://github.com/NixOS/nixpkgs/pull/414079/commits/d004e444135eba374cdf723afb623fbd4955a264 wasn't backported.
