From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tensoflow-bin: unsupported configuration: x86_64-darwin_312` / `beets-2.0.0` evaluation error
Date: Wed, 20 Nov 2024 10:02:13 +0000
Message-ID: <356030.c2488132972@nixpkgs.nixlore.dev>
In-Reply-To: <356030@nixpkgs.nixlore.dev>
References: <356030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356030#issuecomment-2488132972
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Should we keep tensorflow at 2.16 on x86_64-darwin?

Well, I would argue that we shouldn't really bother with pinning `tensorflow` for the sole purpose of preserving `x86_64-darwin` compatibility. Is that what you were suggesting @dotlambda ?
If upstream drop supports for a platform, I think that we should simply acknowledge it and update `meta.platforms` accordingly.
