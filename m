From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize on specific JDK Versions
Date: Mon, 14 Jul 2025 18:28:06 +0000
Message-ID: <313211.c3070562619@nixpkgs.nixlore.dev>
In-Reply-To: <313211@nixpkgs.nixlore.dev>
References: <313211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313211#issuecomment-3070562619
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we add metadata to JDK-based packages that specifies a minimum and/or maximum JDK? The minimum version would be mandatory (would default to the dependency version currently used) and maximum could be set if there is a known issue (currently) preventing update.

It might also be possible to create a test that tries to build all JDK packages with a new (e.g. LTS) JDK and creates an issue against the package if that package fails.  (I know this is ambitious, but I think it can be done with an override and should probably be opt-in for each package.)
