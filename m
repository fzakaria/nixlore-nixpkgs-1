From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Tue, 27 Jan 2026 12:07:04 +0000
Message-ID: <391574.c3804847322@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#issuecomment-3804847322
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using zsh too and it's working well for me when the VT is opened first time, which covers 90% of my use. But if I open another VT and then I go back into an already open VT:

- screen stays black until I press a key (always)
- Ctrl key appears to be "stuck" (always pressed) but this happens on random. I haven't found a way to unstick it once the VT is in this mode

However both problems still exist when I don't use this PR, so it looks like an upstream issue.
