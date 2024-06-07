From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Fri, 07 Jun 2024 16:48:35 +0000
Message-ID: <305026.c2155191253@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2155191253
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that #290715 got merged, please rebase.
> 
> Maybe we don't even need this PR at this point, then please remove pnpm from nodePackages.

I'm going to close this PR since its intention was to update pnpm to version 9 which was resolved via https://github.com/NixOS/nixpkgs/pull/290715 if I understand it correctly. Anything else should probably go into a fresh PR.
