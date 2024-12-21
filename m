From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd: fix permissions error when creating drift file
Date: Sat, 21 Dec 2024 17:10:22 +0000
Message-ID: <367064.r2518691757@nixpkgs.nixlore.dev>
In-Reply-To: <367064@nixpkgs.nixlore.dev>
References: <367064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367064#pullrequestreview-2518691757
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good to me. Tested with `nix-build nixos/tests/ntpd.nix` and that produced a successful outcome:

    (finished: must succeed: su -s /bin/sh -c "touch /var/lib/ntp/ntp.drift" ntp, in 0.19 seconds)
    (finished: run the VM test script, in 26.40 seconds)
    test script finished in 26.48s

Reviewed-by: chewblacka <chewblacka@users.noreply.github.com>
