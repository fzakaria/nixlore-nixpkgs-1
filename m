From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Mon, 10 Feb 2025 18:43:12 +0000
Message-ID: <380960.c2648927096@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960#issuecomment-2648927096
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we disallow downloading content from the internet during build

I thought that's what it was, but it's not downloading from the internet, and I confirmed with the other sequoia devs.

See:  `"--url=file://debian/SHA512SUMS",`
