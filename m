From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 17:11:57 +0000
Message-ID: <276158.c1868333729@nixpkgs.nixlore.dev>
In-Reply-To: <276158@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#issuecomment-1868333729
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paulsmith please change the pname to the static value as torres suggested, but leave the comments there.
This was a slight oversight on my part and having it set to pname can have bad interactions with overrides and inherits.

@AndersonTorres next time you do a review please write at least some explanation on why you are suggesting which change.
