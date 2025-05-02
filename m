From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopengl: update libgl patching
Date: Fri, 02 May 2025 21:02:40 +0000
Message-ID: <403739.c2848115660@nixpkgs.nixlore.dev>
In-Reply-To: <403739@nixpkgs.nixlore.dev>
References: <403739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403739#issuecomment-2848115660
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you set `pythonImportsCheck` to `[ "OpenGL" "OpenGL.GL" "OpenGL.GLX" ];`?
