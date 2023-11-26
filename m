From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Sun, 26 Nov 2023 14:30:19 +0000
Message-ID: <269790.c1826799447@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1826799447
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any error output?
Is the error new or did you use spotify before already? If so, wild guess would be dropping the cache (e.g. `mv ~/.cache/spotify ~/.cache/spotify.bak` to not throw it away if that wasn't the problem)
