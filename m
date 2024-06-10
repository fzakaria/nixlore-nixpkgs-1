From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Mon, 10 Jun 2024 11:56:52 +0000
Message-ID: <299343.c2158148380@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2158148380
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you then maybe wrap the binary such that it changes working directory on launch?

The problem is the game files can be anywhere. Upstream expects you to drop the `relive` binary where you have the game. Not sure how to wrap that when the destination can be anything.
