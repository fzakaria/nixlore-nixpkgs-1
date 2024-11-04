From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Mon, 04 Nov 2024 00:12:34 +0000
Message-ID: <351860.c2453635201@nixpkgs.nixlore.dev>
In-Reply-To: <351860@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#issuecomment-2453635201
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It includes git dependencies, so i had to include the lock file and switch from `cargoHash` to `cargoLock`.
- The master branch has a minor bug caused by `clap` dependency update, which causes the daemon to fail to auto-start if it's not already running due to wrong arguments in the start function. I submitted the patch upstream too.
