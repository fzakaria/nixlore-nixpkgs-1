From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: srcOnly chromium
Date: Tue, 13 May 2025 20:58:32 +0000
Message-ID: <406603.c2877926926@nixpkgs.nixlore.dev>
In-Reply-To: <406603@nixpkgs.nixlore.dev>
References: <406603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406603#issuecomment-2877926926
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, please note that this approach will not work in not work in nixpkgs. The resulting out dir is almost 15 GB in size, while https://hydra.nixos.org/ currently enforces a max_output_size of roughly 4 GB (give or take).

I don't think there's a good way around this. Is there a more recommended way to reproducibly pull the chromium source tree into a builder?

Also, my understanding was that `max_output_size` only applied to outputs in the final closure, not intermediates.

Closing as `srcOnly chromium.browser` is probably correct.
