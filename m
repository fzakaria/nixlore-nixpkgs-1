From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Tue, 10 Sep 2024 02:27:09 +0000
Message-ID: <336646.c2339484887@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2339484887
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hansfbaier, I believe shader compilation is the responsibility of the OpenGL/Vulkan driver (typically Mesa), not the client. A direct dependency on `libllvm` is not necessary.
Try it out. If the program still starts up without that, then it is ok.
