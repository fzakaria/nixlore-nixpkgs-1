From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromGitHub` with `fetchSubmodules` have issues with HTTPS when using an alternate nix store
Date: Sun, 29 Sep 2024 16:17:36 +0000
Message-ID: <345226.c2381414396@nixpkgs.nixlore.dev>
In-Reply-To: <345226@nixpkgs.nixlore.dev>
References: <345226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345226#issuecomment-2381414396
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbertson I think we need to make the change suggested in https://github.com/NixOS/nixpkgs/pull/303307#discussion_r1755309164 to check whether the file actually exists and is readable before using it.
