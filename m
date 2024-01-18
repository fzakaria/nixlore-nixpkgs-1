From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Thu, 18 Jan 2024 22:10:45 +0000
Message-ID: <281812.rc1458029290@nixpkgs.nixlore.dev>
In-Reply-To: <281812.rc1458017593@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev> <281812.rc1458017593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#discussion_r1458029290
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix

Also, this really looks like something they better not be doing. Usually, pkg-config is a decent compromise. Opinion: we should add .pc exports in llama.cpp upstream (ping me if you open a PR), and we should open a pr to ollama, switching from go:embed to the pkg-config stuff so they don't hard-code any paths
