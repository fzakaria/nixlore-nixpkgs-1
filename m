From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: moondeck-buddy
Date: Fri, 24 Jan 2025 07:09:07 +0000
Message-ID: <354802.c2611751606@nixpkgs.nixlore.dev>
In-Reply-To: <354802@nixpkgs.nixlore.dev>
References: <354802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354802#issuecomment-2611751606
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to add this (#375287) a couple days ago, hopefully it doesn't take too long to get merged!

@nuko2MB thanks for the snippet! I was handling the steam binary issue by setting the path in the settings file, so patching the file is a much better way to go about this, I've just updated my PR to include it!

Question: would it make more sense to change the path to `/usr/bin/env steam`?
