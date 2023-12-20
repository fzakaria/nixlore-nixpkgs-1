From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove isNull where it decreases readability and code understanding
Date: Wed, 20 Dec 2023 02:55:42 +0000
Message-ID: <275548.c1863772993@nixpkgs.nixlore.dev>
In-Reply-To: <275548@nixpkgs.nixlore.dev>
References: <275548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275548#issuecomment-1863772993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the PR to only remove it where it decreases readability. Especially ``!isNull`` is in my opinion the same category as stacking multiple with: you should not do that.
