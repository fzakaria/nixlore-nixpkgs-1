From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shpool: init at 0.6.2
Date: Sat, 10 Aug 2024 15:38:49 +0000
Message-ID: <325212.c2282189056@nixpkgs.nixlore.dev>
In-Reply-To: <325212@nixpkgs.nixlore.dev>
References: <325212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325212#issuecomment-2282189056
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot find the `systemd` service that is installed when running `systemd` nor `systemd --user`, however under NixOS, I can find the service with `systemd --user`, not sure how it would be possible to fix this issue for non NixOS distros.
