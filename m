From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Mon, 12 May 2025 12:33:58 +0000
Message-ID: <406125.c2872381326@nixpkgs.nixlore.dev>
In-Reply-To: <406125@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#issuecomment-2872381326
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Allrighty, what do you suggest to do here then?

I would set `license = lib.licenses.open-webui;`, leave a comment above that that there was a legally questionable MIT → BSD3 relicensing before the switch, and add a comment to the `licenses.nix` entry that it’s not marked as redistributable due to that relicensing.

(I’d also switch to different software that is less cavalier with other people’s contributions, but that’s just me…)
