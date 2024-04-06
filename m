From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Sat, 06 Apr 2024 18:17:46 +0000
Message-ID: <292338.r1984596331@nixpkgs.nixlore.dev>
In-Reply-To: <292338@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#pullrequestreview-1984596331
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `broken = stdenv.isDarwin` in meta, since ofborg builds don't work there. (I'd suggest `platforms = platforms.linux` though, as GPU drivers are really different across OSes, and you didn't test it on other OSes)
