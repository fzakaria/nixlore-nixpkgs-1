From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `update-lingering` activation script is broken
Date: Mon, 26 Feb 2024 14:52:10 +0000
Message-ID: <283769.c1964331718@nixpkgs.nixlore.dev>
In-Reply-To: <283769@nixpkgs.nixlore.dev>
References: <283769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283769#issuecomment-1964331718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we fix this with a three line change or not? Can we check if the user exists in users.users and then skip the disable?
If the fix is not trivial, we should at least mark it properly.
