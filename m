From: "st3iny" <st3iny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28 notify_push Failed to connect to database
Date: Sat, 12 Oct 2024 12:19:12 +0000
Message-ID: <310335.c2408544031@nixpkgs.nixlore.dev>
In-Reply-To: <310335@nixpkgs.nixlore.dev>
References: <310335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310335#issuecomment-2408544031
X-GitHub-Login: st3iny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. The exported `DATABASE_URL` string built in the `nextcloud-notify_push.nix` module is currently broken when connecting to MySQL via a socket.

I fixed it locally and will try to submit a patch soon.
