From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 12:46:39 +0000
Message-ID: <304385.c2059009480@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#issuecomment-2059009480
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER sorry if I'm duplicating your work, but I just added a commit that switches `garnet` to a 6/7/8 composite sdk.

It didn't even build before this change.  I think what happened is that it was merged shortly after the march dotnet upgrade, so the deps were wrong from the start.

I checked that it builds before with both the old and new dotnet versions.
