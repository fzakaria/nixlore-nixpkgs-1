From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass-ng: init at 0.0.22
Date: Mon, 10 Mar 2025 21:26:16 +0000
Message-ID: <352574.c2711879415@nixpkgs.nixlore.dev>
In-Reply-To: <352574@nixpkgs.nixlore.dev>
References: <352574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352574#issuecomment-2711879415
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh.. why did you commit all of node_modules to git?

Every release is a single file hardened binary executable! 

All resources, website, webserver, css, images ... are embedded within the one static-
linked-binary with virtual (in-memory) fast read-only and secure / immutable file system. 

- No Container needed!
- No File System Access needed!
- Reduced attac surface. 
- No external dependencies.
- One file to update or clean removal.
