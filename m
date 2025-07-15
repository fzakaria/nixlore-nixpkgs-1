From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_24.aarch64-darwin
Date: Tue, 15 Jul 2025 08:06:51 +0000
Message-ID: <423244.c3072568087@nixpkgs.nixlore.dev>
In-Reply-To: <423244@nixpkgs.nixlore.dev>
References: <423244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423244#issuecomment-3072568087
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Hydra builds with the sandbox disabled on Darwin, so it won't reproduce this failure. I think it's worth keeping this open until the sandbox failures are addressed.

I looked into this a few days ago. I think these patches should do it:

- https://github.com/al3xtjames/nixpkgs/commit/6fec18b41ce83adefe5e364556f7e2c5d1141130
- https://github.com/al3xtjames/nixpkgs/commit/4fb2f0ed7c611b094cd5d9db2d56e47e11595023
