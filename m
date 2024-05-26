From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sun, 26 May 2024 06:16:33 +0000
Message-ID: <285941.c2132081430@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2132081430
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having some issues with the dependency generation, I just get an empty file for some reason. Running `nuget-to-nix` manually on the directory that contains the packages from the restore also returns empty, not sure what I am doing wrong.

Sorry, I do not know what you are doing wrong, does it return any errors (also you are running make-deps.nix right?)

In other news, I have been working on how to get 4.3 working with nix and am just figuring out what deps i need for the wayland support
