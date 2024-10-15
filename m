From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: fix build on `staging-next`
Date: Tue, 15 Oct 2024 20:55:28 +0000
Message-ID: <348884.c2415112909@nixpkgs.nixlore.dev>
In-Reply-To: <348884@nixpkgs.nixlore.dev>
References: <348884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348884#issuecomment-2415112909
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on `staging-next` depends on the prerequisite:
- https://github.com/NixOS/nixpkgs/pull/348870
