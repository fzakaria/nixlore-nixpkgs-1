From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Sun, 10 Mar 2024 20:57:03 +0000
Message-ID: <294532.c1987359650@nixpkgs.nixlore.dev>
In-Reply-To: <294532@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For that, I owe you a thanks because I would never come up with it myself.

Feel free to use the code i have in my repo at anytime. :slightly_smiling_face: .  i created that back the days when there was a discussion how a proton derivation has to look like when not having everything sitting in bin, but because of what ever reason never commited to my git repo, lucky vscode has a nice history, so i revived that code snippet when i readed the new compat pr for testing.

> Looks good but maybe an update script would be nice.

Having some experience with running the nix-update logic, i highly recommend to use the created releases for a update script but not the tags (sadly nix-update loads the releases.atom, which contains both), it sometimes happens that GloriousEggroll pushes the tags but the github releases dont get created due to some ci stuff, last when that happened was 8-33 where a tag was created but no releases exists (and as i read no announcement on the discord that it has been removed i just assume that there had been troubles with ci).
