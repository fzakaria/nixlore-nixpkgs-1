From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: default enableEGL to true
Date: Tue, 23 Jul 2024 05:39:32 +0000
Message-ID: <328907.c2244294959@nixpkgs.nixlore.dev>
In-Reply-To: <328907@nixpkgs.nixlore.dev>
References: <328907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328907#issuecomment-2244294959
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not saying we should fear touching things, I'm just saying we should be really careful with things like this, and we should definitely document why we're making changes when making them. Looking into it more, it seems like enabling EGL just completely disables GLX code paths, which breaks things. The Arch people have a patch for this we may want to steal: https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/blob/main/egl+glx.patch?ref_type=heads.
