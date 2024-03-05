From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: Add missing dependency on linuxHeaders
Date: Tue, 05 Mar 2024 16:13:08 +0000
Message-ID: <293533.c1979133454@nixpkgs.nixlore.dev>
In-Reply-To: <293533@nixpkgs.nixlore.dev>
References: <293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293533#issuecomment-1979133454
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like without this change, the Linux headers are still being picked up. Is that included automatically when the platform is Linux?
