From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: remove
Date: Mon, 04 May 2026 14:02:03 +0000
Message-ID: <270449.c4371674066@nixpkgs.nixlore.dev>
In-Reply-To: <270449@nixpkgs.nixlore.dev>
References: <270449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270449#issuecomment-4371674066
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure it uses a maintained openssl version, we won't accept new insecure packages.

Our packaging standards have changed significantly in the last couple of years as well, so make sure the new package complies to our current standards.
