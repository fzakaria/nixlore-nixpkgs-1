From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Wed, 28 Aug 2024 03:28:20 +0000
Message-ID: <337261.c2314127636@nixpkgs.nixlore.dev>
In-Reply-To: <337261@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#issuecomment-2314127636
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would fetch `${widevine-cdm}` from upstream.

Where does it do that?

> How can I make it use a locally built version of widevine because upstream does not support aarch64

You can run that command in your branch.

> and would that also require for me to rebuild chromium?

Any dependency or derivation changes to Chromium would cause a rebuild.
