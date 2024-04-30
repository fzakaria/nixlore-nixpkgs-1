From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Tue, 30 Apr 2024 13:39:29 +0000
Message-ID: <307792.c2085361795@nixpkgs.nixlore.dev>
In-Reply-To: <307792@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#issuecomment-2085361795
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest you do not mix upgrade of a package and adding an update script. It is better to just add the update script and then, see if the update script is going to properly upgrade the package.

I did add the update script, staged it, ran it, realized that the hash didn't update because the rev was hardcoded, reset back to the staged step, changed the rev,  ran the update script again and the hash did change.

This for all three packages.
