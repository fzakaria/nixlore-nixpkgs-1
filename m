From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.f3d: 2.4.0 -> 2.5.0
Date: Sun, 07 Jul 2024 21:32:05 +0000
Message-ID: <324022.c2212583140@nixpkgs.nixlore.dev>
In-Reply-To: <324022@nixpkgs.nixlore.dev>
References: <324022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324022#issuecomment-2212583140
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think f3d by default chooses the incorrect backend to render the view when EGL is available, which may from my experience with pyopengl be changed through a runtime environment variable. I prefer however to not wrap f3d, and this PR now matches what upstream does
