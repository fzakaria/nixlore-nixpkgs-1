From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: 2024-06-01 -> 2024-07-02
Date: Tue, 02 Jul 2024 08:07:07 +0000
Message-ID: <323864.c2202256313@nixpkgs.nixlore.dev>
In-Reply-To: <323864@nixpkgs.nixlore.dev>
References: <323864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323864#issuecomment-2202256313
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think we can remove chromium from passthru tests? ofborg always fails to build it anyway, and forcing ofborg to compile something as big as it is just stealing CPU time that can be used for building stuff that can be verified.
