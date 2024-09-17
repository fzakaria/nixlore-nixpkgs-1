From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mpv failed to start
Date: Tue, 17 Sep 2024 08:50:51 +0000
Message-ID: <337428.c2354925523@nixpkgs.nixlore.dev>
In-Reply-To: <337428@nixpkgs.nixlore.dev>
References: <337428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337428#issuecomment-2354925523
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm sorry but opengl on non-NixOS Linux is simply not supported in Nixpkgs at this time.

If you have a problem purely with pipewire on non-NixOS Linux we could perhaps look into that because that should work but OpenGL will not work until at least https://github.com/NixOS/nixpkgs/issues/31189 is solved and it's a hard problem.
