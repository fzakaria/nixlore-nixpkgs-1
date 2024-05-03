From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: add wrapGAppsHook3 to fix file dialog
Date: Fri, 03 May 2024 16:57:08 +0000
Message-ID: <308757.c2093398551@nixpkgs.nixlore.dev>
In-Reply-To: <308757@nixpkgs.nixlore.dev>
References: <308757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308757#issuecomment-2093398551
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not escape `${glibcLocales}`. In addition, you need to remove the double quotes, because bash considers the content within the double quotes to be a whole string, and when passed to the command, it will be used as an argument.
