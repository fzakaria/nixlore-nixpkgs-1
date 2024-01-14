From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: wrap with FHSEnv
Date: Sun, 14 Jan 2024 14:36:28 +0000
Message-ID: <280833.r1820242019@nixpkgs.nixlore.dev>
In-Reply-To: <280833@nixpkgs.nixlore.dev>
References: <280833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280833#pullrequestreview-1820242019
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested running the application using `nixpkgs-review`.
Tested creating a new project, and generating the code. The login window opened, it didn't take in my key presses very well. I had to type the same key multiple times before it accepted a key. Very annoying for the password, but I would consider this a bug in the app, not the nix configuration.

From what I can tell, it's working as expected, and the mentioned bug is resolved.

Reviewed-by: angaz <angaz@users.noreply.github.com>
