From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Thu, 19 Sep 2024 21:24:02 +0000
Message-ID: <338470.c2362226018@nixpkgs.nixlore.dev>
In-Reply-To: <338470@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#issuecomment-2362226018
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely, if you can get `autopatchelfHook` to work, that would be preferable, but it's not blocking. You should squash your subsequent changes to `package.nix` into a single commit though.
