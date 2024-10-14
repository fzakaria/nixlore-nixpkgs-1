From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add passthru.updateScript
Date: Mon, 14 Oct 2024 10:19:56 +0000
Message-ID: <348459.c2410719921@nixpkgs.nixlore.dev>
In-Reply-To: <348459@nixpkgs.nixlore.dev>
References: <348459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348459#issuecomment-2410719921
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While having an automated process is great, it becomes pointless if it can't do the job correctly.

Yes, I agree with that, I add this because I find that this package is updated very frequently, and at least half of them only change the version number and hash.  so maybe a an update script can be helpful for half of the cases :)

We can check that from [here](https://github.com/NixOS/nixpkgs/pulls?q=open-webui+in%3Atitle)
