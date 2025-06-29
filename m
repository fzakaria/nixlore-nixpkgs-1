From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 29 Jun 2025 16:44:24 +0000
Message-ID: <421042.c3016850818@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#issuecomment-3016850818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've discussed modemmanager, and it is a less interesting target for closure size reduction. But in the long run most of the dependencies should be made optional runtime dependencies.
