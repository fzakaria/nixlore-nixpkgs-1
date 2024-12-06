From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: remove 3.11 version, not needed any more
Date: Fri, 06 Dec 2024 13:29:35 +0000
Message-ID: <360240.c2523260545@nixpkgs.nixlore.dev>
In-Reply-To: <360240@nixpkgs.nixlore.dev>
References: <360240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360240#issuecomment-2523260545
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why the @NixOS/geospatial team wasn't mentioned by ofborg... 

Actually, I checked upstream, and all the version from 3.9 up to 3.13 are not yet EOL'd.

I think we should either include all of them, or just the latest (with the exception of 3.9 for django). What is best according to you @NixOS/geospatial? I'll weakly vote for keeping only the latest.
