From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-remote-desktop: re-enable tests
Date: Thu, 04 Jul 2024 13:06:07 +0000
Message-ID: <324361.c2208940172@nixpkgs.nixlore.dev>
In-Reply-To: <324361@nixpkgs.nixlore.dev>
References: <324361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324361#issuecomment-2208940172
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Failed to start EGL thread: Missing extension 'EGL_EXT_platform_base'
> 
> Does this mean the test needs to run in a VM?

🤷‍♀️ Down the rabbit hole we go.

Maybe it is possible to use mesa software rendering but this is not something I am very familiar with.
