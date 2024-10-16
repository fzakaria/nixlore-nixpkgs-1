From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cantata
Date: Wed, 16 Oct 2024 10:49:38 +0000
Message-ID: <348972.c2416447668@nixpkgs.nixlore.dev>
In-Reply-To: <348972@nixpkgs.nixlore.dev>
References: <348972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348972#issuecomment-2416447668
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is because cantata can't build against ffmpeg 7. A short-term fix would be to just use ffmpeg 6 in the derivation, but we should really switch to a fork of cantata which supports newer versions of ffmpeg (as the original has been archived): #315695
