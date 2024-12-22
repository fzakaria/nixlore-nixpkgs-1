From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Version of prismlauncher can't see libraries located in The mods directory
Date: Sun, 22 Dec 2024 21:36:51 +0000
Message-ID: <367452.c2558609793@nixpkgs.nixlore.dev>
In-Reply-To: <367452@nixpkgs.nixlore.dev>
References: <367452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367452#issuecomment-2558609793
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've already tried  `additionalLibs`, `additionalPrograms`, and nix-dl they don't work because the mod isn't reading `LD_LIBRARY_PATH` or `PATH` https://github.com/CinemaMod/java-cef/blob/d5e3cece98755ff1e5af39261e6a486a5d9adb5d/java/org/cef/CefApp.java#L452
