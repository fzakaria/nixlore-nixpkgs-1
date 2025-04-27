From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: Installation settings popup is not scrollable
Date: Sun, 27 Apr 2025 19:57:05 +0000
Message-ID: <402282.c2833616330@nixpkgs.nixlore.dev>
In-Reply-To: <402282@nixpkgs.nixlore.dev>
References: <402282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402282#issuecomment-2833616330
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My immediate thought is this might be caused by using a newer Electron version than upstream, which is on an EOL version, as this has caused breakages with previous bumps.  I shall investigate.
