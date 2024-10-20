From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sh: /dev/fd/63: No such file or directory
Date: Sun, 20 Oct 2024 18:06:34 +0000
Message-ID: <350071.c2425160526@nixpkgs.nixlore.dev>
In-Reply-To: <350071@nixpkgs.nixlore.dev>
References: <350071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350071#issuecomment-2425160526
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo` closes file descriptors other than stdin/stdout/stderr. Try it without `sudo` (the install instructions recommend running it without: https://nixos.org/download/).
