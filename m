From: "KczBen" <KczBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Thu, 26 Sep 2024 17:29:09 +0000
Message-ID: <343806.c2377540411@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2377540411
X-GitHub-Login: KczBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know where `dwl` puts its cache, so I can't help with that sadly. But for Electron apps, they put their shader cache in `~/.config/<app_name>/GPUCache`, because... Electron. That's just how they do things.
