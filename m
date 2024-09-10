From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Tue, 10 Sep 2024 14:58:26 +0000
Message-ID: <341028.c2341147352@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2341147352
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't follow. Propagated inputs follow the same offsets as normal, so they should not be causing issues on cross. Even if they are, the hook could simply add qtwayland to QT_PLUGIN_PATH without propagating it.
