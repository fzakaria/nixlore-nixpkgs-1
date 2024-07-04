From: "jmarshall" <jmarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htslib: 1.19.1 -> 1.21
Date: Thu, 04 Jul 2024 03:45:04 +0000
Message-ID: <304423.c2208068250@nixpkgs.nixlore.dev>
In-Reply-To: <304423@nixpkgs.nixlore.dev>
References: <304423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304423#issuecomment-2208068250
X-GitHub-Login: jmarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you don't use `make install`, you are missing (amongst other things) the man pages and a recently added utility.
