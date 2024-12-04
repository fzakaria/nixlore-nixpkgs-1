From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1.init.sh: Prevent unsafe remount and correct fstab syntax
Date: Wed, 04 Dec 2024 05:07:38 +0000
Message-ID: <358035.r2477299743@nixpkgs.nixlore.dev>
In-Reply-To: <358035@nixpkgs.nixlore.dev>
References: <358035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358035#pullrequestreview-2477299743
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huh, I assumed there'd be a test somewhere in `nixos/tests` I could use to verify this works ok but I don't see anything particularly useful.

It looks ok to me. Wouldn't mind seeing a test added though :)

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
