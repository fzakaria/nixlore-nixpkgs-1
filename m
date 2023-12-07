From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Thu, 07 Dec 2023 09:21:45 +0000
Message-ID: <267434.c1844979438@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1844979438
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right! It is actually the git executable that causes the problem. If I switch back to the bundled one the commit graph disappears again. Interesting that this changes something but now we are smarter. The libGL errors persist, though. I will make a separate PR adding it, then. If you feel we can close this issue please feel free to do so. :) It is just a workaround but a good one. :smile:
