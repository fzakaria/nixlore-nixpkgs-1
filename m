From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Sun, 24 Nov 2024 20:30:54 +0000
Message-ID: <358664.c2496217669@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2496217669
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs#envision-unwrapped package will always be missing dependencies by design; the package you should use is almost always nixpkgs#envision. Regardless, I can confirm that nearly all drivers report missing dependencies. I've opened https://gitlab.com/gabmus/envision/-/issues/144 which if implemented should help avoid this issue in the future.
