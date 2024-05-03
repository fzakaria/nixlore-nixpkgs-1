From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: add wrapGAppsHook3 to fix file dialog
Date: Fri, 03 May 2024 10:09:10 +0000
Message-ID: <308757.c2092702763@nixpkgs.nixlore.dev>
In-Reply-To: <308757@nixpkgs.nixlore.dev>
References: <308757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308757#issuecomment-2092702763
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are wrapping the result binary two times. Also doesn't qt file choose pop up?
