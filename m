From: "KczBen" <KczBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Tue, 24 Sep 2024 12:33:12 +0000
Message-ID: <343806.c2371143967@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2371143967
X-GitHub-Login: KczBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this issue when searching for the error message. For what it's worth, this is also happening on Debian Sid/unstable at the moment, with Mesa 24.2.3. Downgrading to Mesa 24.2.2 fixes the issue there.
