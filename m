From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk_8: 8.0.101 -> 8.0.201, dotnet-sdk_7: 7.0.405 -> 7.0.406, dotnet-sdk: 6.0.418 -> 6.0.419
Date: Mon, 26 Feb 2024 20:29:55 +0000
Message-ID: <289808.c1965209485@nixpkgs.nixlore.dev>
In-Reply-To: <289808@nixpkgs.nixlore.dev>
References: <289808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289808#issuecomment-1965209485
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still missing packages in the 6/7 sdk version files (take a look at the end of the diffs), as I mentioned in my review.

I fixed that up and made #291656.  I also added a test for single-file compilation, which would have caught the missing ILLink package dependency.

Maybe consider pulling those changes in here?
