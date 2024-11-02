From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Sat, 02 Nov 2024 18:45:57 +0000
Message-ID: <304951.c2453091762@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2453091762
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this still works.
So if I go into the Nix store where the app is located, inside the plugins folder I can see the plugins there, but they never show up inside the IDE as installed. I wonder if they changed something about how plugins need to be declared?
I tried your function too @theCapypara and it's the same.
