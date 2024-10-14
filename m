From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop flattenInclude hack
Date: Mon, 14 Oct 2024 09:41:29 +0000
Message-ID: <348483.c2410616061@nixpkgs.nixlore.dev>
In-Reply-To: <348483@nixpkgs.nixlore.dev>
References: <348483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348483#issuecomment-2410616061
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this specific package, yes. Generally, this is a buildEnv / symlink loops issue, and I think the endgame should be to just ban symlink loops treewide.
