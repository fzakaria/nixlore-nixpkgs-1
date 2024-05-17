From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 10:28:06 +0000
Message-ID: <312338.c2117255916@nixpkgs.nixlore.dev>
In-Reply-To: <312338@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#issuecomment-2117255916
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird has been done, I will check next week regarding my formatter setup as I was a 100% sure that I had the rfc-style nixfmt installed. But as it seems, it does not work.

Seems like nix-mode just searches for the "nixfmt" binary by default: https://github.com/NixOS/nix-mode/blob/master/nix-format.el#L11-L12 (tho I haven't used emacs so maybe I missed something). Maybe you installed nixfmt from another package, or from older/stable branch? For example formatting the original code with `nixos-23.11#nixfmt` doesn't change anything, just like what you've experienced.
