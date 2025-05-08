From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 08 May 2025 15:20:07 +0000
Message-ID: <405282.r2825512139@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#pullrequestreview-2825512139
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd say this is an issue with your own packages, not `combinePackages`.
You should be wrapping them the same way they are in nixpkgs.
