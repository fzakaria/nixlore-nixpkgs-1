From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 16:34:03 +0000
Message-ID: <346189.c2391849909@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391849909
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think --ozone-platform=wayland is there intentionally so only the change to shell wrapper should remain.

it was there intentionally but I tried to do what gitkraken does and it works fine without so I thought I'd roll with it :)
