From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nptyping: Fix test bug
Date: Tue, 16 Apr 2024 20:22:20 +0000
Message-ID: <303716.c2059862733@nixpkgs.nixlore.dev>
In-Reply-To: <303716@nixpkgs.nixlore.dev>
References: <303716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303716#issuecomment-2059862733
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, attribute, the reason its enforced in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

its because pattern in commit message is what ofborg uses to know what to build.

python is a bit special `python3Packages.nptyping` is correct attribute
but also so is `python311Packages.nptyping`  ( which is currently default python3 ) I have notificed that ofborg doesn't trigger build jobs for python3Packages, so kicking it off manually 

@GrahamcOfBorg build python3Packages.nptyping
