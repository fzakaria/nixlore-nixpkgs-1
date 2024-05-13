From: "Flaaaa" <Flaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Mon, 13 May 2024 08:37:21 +0000
Message-ID: <285941.c2106977079@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2106977079
X-GitHub-Login: Flaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would you modify the code to compile Godot 4.3 instead? I have some Issues with Xwayland and want to try the new native wayland support.
I tried changing the version and commit hash to:
version = "4.3-dev"; #"4.2.2-stable";
commitHash = "89f70e9";
However it still compiles 4.22 :/
