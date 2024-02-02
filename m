From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:15:57 +0000
Message-ID: <278454.c1923781437@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1923781437
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I cannot push the patches upstream, they use hardcoded path (because they expect to be inside a docker container), this is what the patches are about, make the hardcoded path use env vars instead in order to make it configurable.
