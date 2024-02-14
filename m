From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.19.0 -> 1.19.1
Date: Wed, 14 Feb 2024 14:06:42 +0000
Message-ID: <288652.c1943836852@nixpkgs.nixlore.dev>
In-Reply-To: <288652@nixpkgs.nixlore.dev>
References: <288652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288652#issuecomment-1943836852
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

23.11 is still on 1.18.0, so what are our options? backport the 1.19.0 bump and this or backport the security fixes.

assuming that 1.18.0 is affected, but iirc these are protocol level vulnerabilities, so I'd assume it is.
