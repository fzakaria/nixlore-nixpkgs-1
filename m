From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Sat, 03 May 2025 20:34:22 +0000
Message-ID: <398370.c2848797768@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-2848797768
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It occurred again, and after I manually removed the lock it works.

If you're able to reproduce, could you run `lslocks | grep switch-to-configuration.lock` after it fails, _prior_ to deleting the lock file?
