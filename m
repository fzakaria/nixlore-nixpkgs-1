From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Mon, 02 Dec 2024 11:20:05 +0000
Message-ID: <361048.r2472423703@nixpkgs.nixlore.dev>
In-Reply-To: <361048@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#pullrequestreview-2472423703
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like this change in general.

Going from source builds to repackaging a binary is a regression. We can change the original package to build only with .NET 8.0 through patches.

An issue should also be raised upstream to notify them of this EOL if it hasn't already.
