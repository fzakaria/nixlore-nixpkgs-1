From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 12:53:28 +0000
Message-ID: <413207.c2930562637@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930562637
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Except for the darwin hashes this looks good. Either remove the commented code or fill them.

I filled them in using `nix hash convert` and the values from GitHub. 

> The hash is only computed from the downloaded artifact, right? So you don't need cross-compilation for that.

You are right, I don't need cross-compile for that, but I like to test if the hashes also work :) But this should also suffice now.

> Having them in an external JSON file could help you write an update script with uses nix-prefetch to also put the new hashes in place. Just as a recommendation.

The provided ndi package has also a custom update script. Maybe I will sit down and test it out for my use case. Potentially also upstream it, but I am not sure how easy it will be.
