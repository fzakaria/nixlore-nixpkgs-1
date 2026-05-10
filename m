From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 08:39:50 +0000
Message-ID: <371556.c4414858787@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4414858787
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnk the server needs to run in background and then the client will work properly.
Without server, client electron app should still show something tho.

My usual workflow is to put server in background with & and start client.
