From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envision-unwrapped
Date: Fri, 10 Jan 2025 04:19:24 +0000
Message-ID: <372527.c2581711077@nixpkgs.nixlore.dev>
In-Reply-To: <372527@nixpkgs.nixlore.dev>
References: <372527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372527#issuecomment-2581711077
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plot thickens. I can't reproduce the failing derivation, even when enabling the envision NixOS module. It looks like you're on a fairly recent nixpkgs; can you update to the latest nixpkgs unstable just to make sure it wasn't a one-off regression?

I checked the blame for the file; while I've submitted PRs against envision recently, none of them have been merged. The last version bump was a month ago, and the patch was added since then, iirc. Nothing should have changed to cause the patch to not apply.
