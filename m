From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Sat, 23 Nov 2024 10:49:15 +0000
Message-ID: <350966.c2495436757@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2495436757
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @genga898, version 0.5.13 is out now, and I built it successfully, but I’m still getting the same error.

The error seems to be related to java, we might need to patch in java as on of the dependencies to see if it works in our favor.
