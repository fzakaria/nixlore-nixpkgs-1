From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 21:27:19 +0000
Message-ID: <308426.c2091712785@nixpkgs.nixlore.dev>
In-Reply-To: <308426@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#issuecomment-2091712785
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend you to do a "soft reset" by using `git reset --soft HEAD~1` to remove your old name and email from the commit. It will delete the commit from the history and move it's changes back into the staging area. However, make sure to commit your changes first before doing this.
