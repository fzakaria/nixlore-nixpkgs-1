From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm-gps-map: fix library propagation
Date: Sat, 08 Aug 2026 19:41:56 +0000
Message-ID: <402648.c5227791720@nixpkgs.nixlore.dev>
In-Reply-To: <402648@nixpkgs.nixlore.dev>
References: <402648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402648#issuecomment-5227791720
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: osm-gps-maps just received a release candidate for 1.2.1 after 5 years: https://github.com/nzjrs/osm-gps-map/releases/tag/1.2.1-rc1

This includes the propagation fixes, as well as an update to libsoup 3. It is probably a good idea to update to that at some point, though we could also try to wait for a real release. Upstream is looking for testing/feedback (see https://github.com/nzjrs/osm-gps-map/issues/102#issuecomment-5227460006) for anyone interested and actively using this.
