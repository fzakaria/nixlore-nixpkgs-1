From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl edit` uses GNU `nano`
Date: Mon, 25 Dec 2023 22:10:50 +0000
Message-ID: <276778.c1869133123@nixpkgs.nixlore.dev>
In-Reply-To: <276778@nixpkgs.nixlore.dev>
References: <276778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276778#issuecomment-1869133123
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how sudo works, it doesn't preserve envvars unless told to.
