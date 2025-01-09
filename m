From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: Fix build failure
Date: Thu, 09 Jan 2025 17:43:41 +0000
Message-ID: <372437.c2580908556@nixpkgs.nixlore.dev>
In-Reply-To: <372437@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437#issuecomment-2580908556
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the explicit `distutils` dependency. It now builds in 3.12 and 3.13 in my local environment in addition to 3.11.
