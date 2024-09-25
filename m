From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix system authentication
Date: Wed, 25 Sep 2024 04:00:06 +0000
Message-ID: <339384.c2372865011@nixpkgs.nixlore.dev>
In-Reply-To: <339384@nixpkgs.nixlore.dev>
References: <339384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339384#issuecomment-2372865011
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it and it seems to work well. On this particular version (2024.8.x) with a new Bitwarden extension (2024.9.x), I noticed that the system unlock didn't function correctly. Updating the package to the latest version (2024.9.0) fixed the issue and I was able to unlock the extension once again. You might want to rebase your change on master again to pull in the change that updates Bitwarden to 2024.9.0. 

I created a separate branch with a few cherry picked commits to test this [here](https://github.com/alexyao2015/nixpkgs/commits/bitwarden-fix-system-auth-upgrade/).
