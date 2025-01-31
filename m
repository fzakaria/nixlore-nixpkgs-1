From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Fri, 31 Jan 2025 20:29:55 +0000
Message-ID: <361006.c2628347910@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2628347910
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coming back to update my systems and this derivation is still missing the cache... 

i'm loathe to submit changes to kernel arguments like that and push it through myself. it's kept as an arbitrarily low default for memory constrained systems, so i wonder how a change like this would be rolled out w/o impacting them. if it was up to me i'd just cram it in hydra builders' default system configurations.
