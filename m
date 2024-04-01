From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Mon, 01 Apr 2024 10:34:23 +0000
Message-ID: <300051.c2029553723@nixpkgs.nixlore.dev>
In-Reply-To: <300051@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#issuecomment-2029553723
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if you had noticed, but I don't think that my manifest topic has been addressed. [#300051 (comment)](https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545344144) If we need to fix that for chrome or so idk, but at least Firefox should be worth as there is an option for that on nixos.

oh, no i have not (not been notified), i probably thought the script worked because i had run the installer manually beforehand so the files remained in the correct location, which had nothing to do with the installationPhase, my Bad, thanks for noticing!  i will have a look at how to fix that later

> Also the newly added commits are not kind of worth keeping. 

wdym, i should squash the commits into a single one, i.e. not worth keeping in git history, or i should revert/reset them, i.e. not worth keeping the contents of 'em?

> Instead of merging you should also consider rebasing.

aight, i just used the webbased resolver here in github. will also fix that later
