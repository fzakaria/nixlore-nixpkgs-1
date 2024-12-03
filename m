From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] dotnet: fixes
Date: Tue, 03 Dec 2024 13:02:32 +0000
Message-ID: <361438.c2514502941@nixpkgs.nixlore.dev>
In-Reply-To: <361438@nixpkgs.nixlore.dev>
References: <361438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361438#issuecomment-2514502941
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm backporting the new aliases because I think it's unintuitive for them to not exist in the release branch.

I'm backporting the fetch fixes because they may be required for (security) updates.
