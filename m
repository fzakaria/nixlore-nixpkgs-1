From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump all* JDK packages
Date: Wed, 22 May 2024 18:38:31 +0000
Message-ID: <286267.c2125501719@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267#issuecomment-2125501719
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No idea. As far as I am aware this has been ready to merge for a couple of weeks now.
> 
> Can I merge this?

liff brought up the point that the JetBrains Runtime should probably stay on Java 17, since that is what is bundled with the IDEs (see [here](https://intellij-support.jetbrains.com/hc/en-us/articles/206544879-Selecting-the-JDK-version-the-IDE-will-run-under)), so will need a little bit to fix that, but after that we should theoretically be good to merge.
