From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: fix build with GCC 13
Date: Tue, 16 Jan 2024 09:47:08 +0000
Message-ID: <281140.c1893395667@nixpkgs.nixlore.dev>
In-Reply-To: <281140@nixpkgs.nixlore.dev>
References: <281140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281140#issuecomment-1893395667
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updating to the current release, [5.6.0](https://github.com/Ultimaker/CuraEngine/releases/tag/5.6.0) is also an option.

Agree, but simply updating the source using the same derivation the build fails. I went for the minimal changes that make it build again.
