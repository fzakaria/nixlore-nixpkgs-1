From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Tue, 24 Sep 2024 08:40:02 +0000
Message-ID: <279870.c2370637688@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-2370637688
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now that we have bicep packaged, should we add it to the azure-cli closure? Would add another 150+ MB. I'm not sure it's worth it. One the one hand I like if things work out of the box, but this doesn't seem something hit by many users (no thumbs up on this issue). Wdyt?
