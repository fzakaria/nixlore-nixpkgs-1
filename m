From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Wed, 06 Dec 2023 13:36:07 +0000
Message-ID: <267434.c1842901179@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1842901179
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I've got a mail from the Gitkraken team and they actually said that there were some issues with 9.9.2 and the new commit graph. While 9.10.0 from your branch was also not working initially, it does now after once disabling and the reenabling the new commit graph as suggested by their customer support. Don't ask me why, I've no idea :smile: Maybe some state somewhere. Anyway, as soon as your update from #272139 is merged I think we can close this issue. :)

@nicolas-goudry maybe you could add `libGL` in your branch to the rpath, too?
