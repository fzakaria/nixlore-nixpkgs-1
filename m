From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Fri, 20 Sep 2024 00:32:19 +0000
Message-ID: <342670.c2362481211@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2362481211
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't working with `bicep` yet. Looks like transitive dependencies of project references are not included in the `packages.lock.json`.
