From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Sat, 09 Dec 2023 14:49:41 +0000
Message-ID: <272645.c1848429558@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1848429558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your script, I started adding `passthru.updateScript` to that also ryantm-r can fetch it and noticed that I than need to separate signal-desktop and signal-desktop-beta.
I switched out the custom replace logic with nix-update, which makes it shorter.
