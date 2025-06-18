From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnBerryDeps: "bad certificate format" error on macOS
Date: Wed, 18 Jun 2025 09:40:12 +0000
Message-ID: <415328.c2983447401@nixpkgs.nixlore.dev>
In-Reply-To: <415328@nixpkgs.nixlore.dev>
References: <415328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415328#issuecomment-2983447401
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that is the correct value... and it still doesn't work?
Also, I'm assuming that this issue doesn't happen with the sandbox disabled...

Seems like the time to dive into the rust code to see what exactly is causing the bad certificate error.
I will look into it, but I can't promise I'll find anything.
