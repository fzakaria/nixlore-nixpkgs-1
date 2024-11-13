From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Exegol update 4.3.1 to 4.3.8
Date: Wed, 13 Nov 2024 21:07:25 +0000
Message-ID: <345103.r2434426694@nixpkgs.nixlore.dev>
In-Reply-To: <345103@nixpkgs.nixlore.dev>
References: <345103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345103#pullrequestreview-2434426694
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@charB66 I think a final step would be to add a script to auto update/auto trigger PR using a specific update script I think, I may try and achieve this in a follow up PR, link to the doc here https://nix-community.org/update-bot/

We could also improve reliability by writing a test that spawns a VM, pulls Exegol docker container (the lightest) and `exegol start -l` (with asciinema logging), then just do an "echo Exegol" and check that everything went well.

Could you also leave an approval review @0b11stan as you've done some testing too ?

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
