From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] nodejs: suppress Python warnings on `x86_64-darwin`
Date: Mon, 26 Aug 2024 06:00:51 +0000
Message-ID: <337386.c2309385774@nixpkgs.nixlore.dev>
In-Reply-To: <337386@nixpkgs.nixlore.dev>
References: <337386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337386#issuecomment-2309385774
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a new comment pointing to Rosetta 2 as the likely culprit after a suggestion from @vcunat. It’d be great if someone could reproduce this failure under Rosetta 2, but this should hopefully unblock things for now.
