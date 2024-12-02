From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Mon, 02 Dec 2024 12:37:21 +0000
Message-ID: <361048.c2511429463@nixpkgs.nixlore.dev>
In-Reply-To: <361048@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#issuecomment-2511429463
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like this change in general.
> 
> Going from source builds to repackaging a binary is a regression. We can change the original package to build only with .NET 8.0 through patches.
> 
> An issue should also be raised upstream to notify them of this EOL if it hasn't already.

OK fair enough - I do agree with you. Let me rework the PR
