From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] mongoc: 1.24.4 -> 1.25.4
Date: Tue, 13 Feb 2024 21:40:42 +0000
Message-ID: <288673.c1942661344@nixpkgs.nixlore.dev>
In-Reply-To: <288673@nixpkgs.nixlore.dev>
References: <288673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288673#issuecomment-1942661344
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog of [1.25.0 release](https://github.com/mongodb/mongo-c-driver/releases/tag/1.25.0) seems fine for a backport. It seems the most impactful change is the removal of some OS but it is not really a concern for us.
