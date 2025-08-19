From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Tue, 19 Aug 2025 04:05:12 +0000
Message-ID: <417062.c3199130869@nixpkgs.nixlore.dev>
In-Reply-To: <417062@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#issuecomment-3199130869
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the drawback of enabling GPU=1 by default?

None that I'm aware of. I honestly don't know why I decided to default to `false`, but I agree that it's probably better to have it enabled.
