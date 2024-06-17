From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rioxarray: disable failing tests on aarch64-linux
Date: Mon, 17 Jun 2024 13:06:13 +0000
Message-ID: <320524.c2173350961@nixpkgs.nixlore.dev>
In-Reply-To: <320524@nixpkgs.nixlore.dev>
References: <320524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320524#issuecomment-2173350961
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does upstream handle this? I assume the tests are there for a reason. Is the tested property actually irrelevant for the packages depending on this library?

If not as high precision is needed as the failing tests check for, maybe they can be loosened by lifting the limits rather than completely disabling them?
