From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart` is not reproducible
Date: Thu, 04 Apr 2024 14:23:34 +0000
Message-ID: <286969.c2037357873@nixpkgs.nixlore.dev>
In-Reply-To: <286969@nixpkgs.nixlore.dev>
References: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969#issuecomment-2037357873
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `env` seems to be passed down correctly due to some other change (i was not able to exactly pin it down to the fix yet)

However, the way it's used in the test, the image is not reproducible due to the mentioned issue. Currently trying to get this fixed in systemd.
