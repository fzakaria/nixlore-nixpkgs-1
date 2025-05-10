From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: sync pname to top-level package name
Date: Sat, 10 May 2025 19:34:45 +0000
Message-ID: <405891.c2869125134@nixpkgs.nixlore.dev>
In-Reply-To: <405891@nixpkgs.nixlore.dev>
References: <405891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405891#issuecomment-2869125134
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be documented as a breaking change for nix-env users? It seems like it wasn't the last time it was changed.

This label change breaks nothing since it's just a label that serves as a hint for user in build logs, such that the user can infer package name from logs and build package.

> nix build .#godot4

Would fail.

![image](https://github.com/user-attachments/assets/ebe8a80c-0047-465e-bbfa-4337891ace1f)
