From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Thu, 14 Mar 2024 14:02:43 +0000
Message-ID: <294824.c1997534145@nixpkgs.nixlore.dev>
In-Reply-To: <294824@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#issuecomment-1997534145
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you bump this to 4c88d6b27c9b82ad5b2482bda140025d7068293f ? I know you’ve been waiting for the manual migration steps, but those fixes will help avoid people needing to do them in the first place. If they hit the issue, their kanidm will be completely offline so we should get this rolled out regardless.
