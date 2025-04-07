From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Potentially unused dependencies
Date: Mon, 07 Apr 2025 21:42:57 +0000
Message-ID: <396870.c2784697531@nixpkgs.nixlore.dev>
In-Reply-To: <396870@nixpkgs.nixlore.dev>
References: <396870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396870#issuecomment-2784697531
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they're doc gen deps, they should not be in `buildInputs` but rather `nativeBuildInputs`. If they're in `buildInputs` it's not a false positive.
