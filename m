From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 12 Jan 2025 19:20:31 +0000
Message-ID: <337345.c2585886066@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585886066
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a functioning sound server is useful even when you aren’t using a major desktop environment. 

The default configuration is not functioning, that's the issue.

> You can set services.pipewire.enable = false; if you don’t want it,

It wasn't mentioned in the release notes, so on update you would just get broken audio with no other clue. I had to grep throught nixpkgs to find the module that set the option.
