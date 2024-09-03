From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: unstable-2022-05-01 -> 1.7.4a2
Date: Tue, 03 Sep 2024 11:03:46 +0000
Message-ID: <339113.c2326239661@nixpkgs.nixlore.dev>
In-Reply-To: <339113@nixpkgs.nixlore.dev>
References: <339113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339113#issuecomment-2326239661
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tags seem to exist though: https://github.com/FiloSottile/passage/releases/tag/1.7.4a2

Thanks for the info!

I updated my commit. The hash was generated via
    
    nix-prefetch-url https://github.com/FiloSottile/passage/archive/refs/tags/1.7.4a2.zip

and then converted via

    nix hash to-sri 0a5l5nrhrr2vjjsgdcf424fxdmg0sfy117ys69imnq9ff5pan6s4 --type sha256

Is that correct? Sorry, I'm not very familiar with updating nixpkgs.

Appreciate the help!
