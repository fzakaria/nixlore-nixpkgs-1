From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LASzip{,2}: rename to laszip{,_2}
Date: Sun, 16 Jun 2024 21:57:29 +0000
Message-ID: <320290.c2171901837@nixpkgs.nixlore.dev>
In-Reply-To: <320290@nixpkgs.nixlore.dev>
References: <320290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320290#issuecomment-2171901837
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't that break splicing? We should probably pull from `__splicedPackages`
