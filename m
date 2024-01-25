From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Thu, 25 Jan 2024 09:49:26 +0000
Message-ID: <279426.c1909777143@nixpkgs.nixlore.dev>
In-Reply-To: <279426@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#issuecomment-1909777143
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @a-n-n-a-l-e-e, thanks for trying to keep the quality really high. It's all fair points, I will try to get the right fix this weekend. Please have a look of the suggestion I made:

1. Keep the launch script semantics unchanged from vendor's.
2. Patch desktop file with a special launch command to avoid affect normal launch commands

But I think it's also important to keep it a bit balanced, since this is an usability bug the keeps many from using this software and I am the only volunteer that tries to maintain this rather damned vendor-supplied unfree binary. More contributions to unblock everyone should also have a priority too.
