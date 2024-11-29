From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quilt: enable strictDeps
Date: Fri, 29 Nov 2024 12:21:19 +0000
Message-ID: <359085.c2507710756@nixpkgs.nixlore.dev>
In-Reply-To: <359085@nixpkgs.nixlore.dev>
References: <359085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359085#issuecomment-2507710756
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure `perl` is not necessary at runtime? My bias would be to keep perl at `buildInputs` just in case. (I don't have good context on this.)
