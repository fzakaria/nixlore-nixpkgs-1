From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make squashfs reproducible
Date: Mon, 31 Mar 2025 14:54:36 +0000
Message-ID: <394848.c2766499801@nixpkgs.nixlore.dev>
In-Reply-To: <394848@nixpkgs.nixlore.dev>
References: <394848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394848#issuecomment-2766499801
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fixes the symptom, but I still don’t understand why files in the Nix store sometimes have a timestamp of `1970-01-01 00:00:01 +0000` and sometimes of `1970-01-01 00:00:00 +0000` (note the one second difference). I think that is the root cause of the reproducibility issue, and I think it would be good to understand why it happens, because it may be affecting other things besides the iso.
