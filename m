From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: add meta.platforms
Date: Thu, 13 Mar 2025 15:56:49 +0000
Message-ID: <389261.c2721763494@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261#issuecomment-2721763494
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context I was originally looking at https://github.com/NixOS/nixpkgs/blob/7689aae626aa25c0e0c1a011909f74be9d9ad4a8/pkgs/by-name/h2/h2/package.nix#L56 and thought darwin support was defined package-level.

But then you are completely right: maven itself hasn't been built on darwin for around a year now, even though previous builds are all OK. https://hydra.nixos.org/job/nixpkgs/trunk/maven.aarch64-darwin
