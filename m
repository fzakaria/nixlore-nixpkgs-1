From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: tweak for autoupdate
Date: Sat, 18 Jan 2025 23:55:32 +0000
Message-ID: <374209.c2600305580@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209#issuecomment-2600305580
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does `EDITOR=cat nix edit -f. mongosh` so this won't make any difference.

I expect it will work if `lib.importJSON ./source.json` is removed and use `nix-update-script` instead of the custom `updateScript`.
