From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam(?)
Date: Mon, 14 Oct 2024 07:34:09 +0000
Message-ID: <348369.c2410286036@nixpkgs.nixlore.dev>
In-Reply-To: <348369@nixpkgs.nixlore.dev>
References: <348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348369#issuecomment-2410286036
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so this is actually a bug in our pixman packaging, but also, you somehow have something that pulls in `pixman.dev` in your `hardware.graphics.packages`, so maybe try getting rid of whatever that is.
