From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: rename nvimSkipModule into nvimSkipModules
Date: Wed, 26 Mar 2025 12:05:40 +0000
Message-ID: <393379.c2754180282@nixpkgs.nixlore.dev>
In-Reply-To: <393379@nixpkgs.nixlore.dev>
References: <393379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393379#issuecomment-2754180282
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will silently break anyone using ‘buildVimPlugin’ outside Nixpkgs. We should deprecate the old name, not just drop it without notice.
