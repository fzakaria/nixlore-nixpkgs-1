From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.13 -> 51.15; add Gliczy as maintainer
Date: Sat, 16 Nov 2024 21:32:57 +0000
Message-ID: <353501.c2480816020@nixpkgs.nixlore.dev>
In-Reply-To: <353501@nixpkgs.nixlore.dev>
References: <353501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353501#issuecomment-2480816020
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Core" tab is already present in the current version, as it is only hidden if `bottles` is running as a flatpak, see: https://github.com/bottlesdevs/Bottles/blob/e93cd189e966ed0daf515f8398f12e2cb6dcf620/bottles/frontend/views/preferences.py#L84.

Taking a look at https://github.com/bottlesdevs/Bottles/blob/e93cd189e966ed0daf515f8398f12e2cb6dcf620/bottles/frontend/ui/preferences.blp#L293, it is supposed to list the runtimes and winebridge. I may look more into it in the future.
