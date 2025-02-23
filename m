From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Sun, 23 Feb 2025 07:43:26 +0000
Message-ID: <370468.c2676682247@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2676682247
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked the source code of sillytavern, we need to apply a lot of patches to make it work with read-only install perfectly (Currently you need to get the default data and `config.yaml` using its recommended installation method). I have made issue to upstream (https://github.com/SillyTavern/SillyTavern/issues/3453) and I'll continue this PR after upstream has made these changes.
