From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop 5.5.0 -> 5.6.0
Date: Fri, 23 Feb 2024 22:13:15 +0000
Message-ID: <275836.c1962071482@nixpkgs.nixlore.dev>
In-Reply-To: <275836@nixpkgs.nixlore.dev>
References: <275836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275836#issuecomment-1962071482
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some basic testing and this update works for my case at least. Ran `nix-shell -p nixpkgs-review --command "nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/275836"`, package got build and works.

Edit: you have typo in description, update is to electron 27 not 28
