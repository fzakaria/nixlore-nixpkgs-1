From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduwuit: mark as EOL, nixos/conduwuit: remove
Date: Sun, 13 Apr 2025 15:35:25 +0000
Message-ID: <397902.c2799999989@nixpkgs.nixlore.dev>
In-Reply-To: <397902@nixpkgs.nixlore.dev>
References: <397902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397902#issuecomment-2799999989
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz was this such an urgent security issue it had to be EOL the very same day as the announcement? Leaving no time at all to find and novate to an alternative.

The package has not disappeared. You are free to bypass the warning as explained in the error message, although in that case you will have to compile the package yourself. Furthermore, this only applies to NixOS unstable and the upcoming NixOS 25.05. No action has to be taken if you are using NixOS 24.11, which will still be supported until July this year.

As for the module, you may copy it into your own system's configuration if you relied on it.
