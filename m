From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove explicit nvimRequireCheck
Date: Fri, 10 Jan 2025 04:02:03 +0000
Message-ID: <367801.c2581697107@nixpkgs.nixlore.dev>
In-Reply-To: <367801@nixpkgs.nixlore.dev>
References: <367801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367801#issuecomment-2581697107
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered a bug while trying to remove the require check for `competitest` and created https://github.com/NixOS/nixpkgs/pull/372551 to address, which led to creating https://github.com/NixOS/nixpkgs/pull/372552
