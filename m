From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Wed, 10 Jan 2024 22:05:32 +0000
Message-ID: <273807.c1885812832@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1885812832
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] localhost: nodename nor servname provided, or not known

I don't think I want to deal with the assumptions of this sandbox to make this compile on darwin. I've prepended `${openldap}/bin` to `$PATH`. Hopefully, that will make the up-to-date version take precedence in the test.
