From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Mon, 20 Jan 2025 13:03:55 +0000
Message-ID: <359680.c2602376939@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2602376939
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind, ALVR most likely will not work anymore, without the latest stable release here https://github.com/alvr-org/ALVR/releases/tag/v20.12.0 , at least it did not for me until I applied https://github.com/NixOS/nixpkgs/pull/374869 :)

EDIT: That's to say, that the stable branch will not work anymore, and a backport would of course leave nvidia HW accel borked. But better than nothing.
