From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beeper 3.104.7 broken on unstable
Date: Wed, 22 May 2024 08:17:27 +0000
Message-ID: <313338.c2124158412@nixpkgs.nixlore.dev>
In-Reply-To: <313338@nixpkgs.nixlore.dev>
References: <313338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313338#issuecomment-2124158412
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have been an issue in the GPUCache, likely caused by Electron. Deleting all files in `~/.config/Beeper/GPUCache` has solved it for me, so I'm closing the issue.
