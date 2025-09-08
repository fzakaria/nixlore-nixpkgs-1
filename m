From: "jmholla" <jmholla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maximum allocated gid is 999
Date: Mon, 08 Sep 2025 16:18:37 +0000
Message-ID: <318025.c3267039929@nixpkgs.nixlore.dev>
In-Reply-To: <318025@nixpkgs.nixlore.dev>
References: <318025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318025#issuecomment-3267039929
X-GitHub-Login: jmholla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a machine that is responsible for deploying hundreds of different copies of the same service. This ran fine before my upgrade, but with NixOS 25.05, it runs out of GIDs/UIDs weekly. It's extra odd, because I do see that the system creates the users with higher IDs, but then the actual system switchover returns an error.
