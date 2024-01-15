From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: fix build with `strictDeps = true;`
Date: Mon, 15 Jan 2024 14:03:52 +0000
Message-ID: <281042.c1892236161@nixpkgs.nixlore.dev>
In-Reply-To: <281042@nixpkgs.nixlore.dev>
References: <281042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281042#issuecomment-1892236161
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I must have misremembered that cmocka doesn't have a binary, or confused it with some other framework - I agree that it should moved to `buildInputs`. I do disagree with the first comment, though, in the general case.
