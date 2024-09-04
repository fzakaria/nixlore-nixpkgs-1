From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: fix eval
Date: Wed, 04 Sep 2024 14:56:56 +0000
Message-ID: <339561.c2329294714@nixpkgs.nixlore.dev>
In-Reply-To: <339561@nixpkgs.nixlore.dev>
References: <339561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339561#issuecomment-2329294714
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal, ofborg evals the target branch first, so this PR will fail.
