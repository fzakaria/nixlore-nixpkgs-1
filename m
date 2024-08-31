From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: Do not hardcode test suite path
Date: Sat, 31 Aug 2024 07:43:20 +0000
Message-ID: <336889.c2322817241@nixpkgs.nixlore.dev>
In-Reply-To: <336889@nixpkgs.nixlore.dev>
References: <336889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336889#issuecomment-2322817241
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @imincik: It seems extremely unlikely that it's related to this patch since the decision for whether or not to fetch/cache a build product has nothing to do with the build steps that the derivation runs (other than the fact that adding/removing steps changes the computed derivation hash)

Yes, I understand how this works and I couldn't believe it as well but this is what my tests are showing.
