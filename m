From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/nixpkgs-vet: 0.1.2 -> 0.1.4
Date: Mon, 02 Sep 2024 23:35:26 +0000
Message-ID: <339119.rc1741288914@nixpkgs.nixlore.dev>
In-Reply-To: <339119.r2276207952@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev> <339119.r2276207952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119#discussion_r1741288914
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/check-by-name/pinned-version.txt b/pkgs/test/check-by-name/pinned-version.txt

I'd prefer to keep this around as a symlink to the new one for some time. There's some potential problems with people using older versions of the `run-local.sh` script.
