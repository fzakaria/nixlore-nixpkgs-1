From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 16:08:04 +0000
Message-ID: <328422.c2245655543@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2245655543
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it’s a [known GCC issue](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=65403) and I don’t know if there’s a workaround. I think just making the flags conditional on Clang would be fine, as they can all hopefully be removed on the next upstream version bump. But whatever you decide on is okay with me.
