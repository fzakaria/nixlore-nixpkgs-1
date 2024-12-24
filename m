From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update-python-libraries: migrate git revs to tag
Date: Tue, 24 Dec 2024 05:23:49 +0000
Message-ID: <362222.c2560670009@nixpkgs.nixlore.dev>
In-Reply-To: <362222@nixpkgs.nixlore.dev>
References: <362222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362222#issuecomment-2560670009
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Seems this is blocking a lot of `nixpkgs-update` python packages updates, migrating the `src` to `tag` works but it then fails trying to eval `src.rev` in `meta.changelog`.
