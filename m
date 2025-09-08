From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Mon, 08 Sep 2025 11:55:24 +0000
Message-ID: <415884.c3265947637@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3265947637
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you send a screenshot/video of this?

Sure thing:

https://github.com/user-attachments/assets/7f07d57c-23e4-4640-88e2-21a141eeffa5

I suspect it has to do with the fact that I'm not on gnome and hence `services.gvfs.enable == false`. kolumni told me that gvfs wasn't required anymore, but this problem looks the same as before when I initially tried a pre-release version of bazaar in this PR...

Edit: after the update to 0.4.8:

https://github.com/user-attachments/assets/e733c3cf-94ae-4726-b2c3-4fd9571bf3f1
