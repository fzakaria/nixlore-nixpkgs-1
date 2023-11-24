From: "felixsanz" <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Fri, 24 Nov 2023 11:09:53 +0000
Message-ID: <262469.c1825515647@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1825515647
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is from a release not from source, so why are tests required? They've already tested their library, can't we get it published without tests and add a TODO FIXME comment like many other python libraries?
