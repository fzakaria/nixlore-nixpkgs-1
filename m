From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add overridden versions of ollama to `all-packages.nix`
Date: Wed, 12 Jun 2024 12:35:44 +0000
Message-ID: <319205.c2162898974@nixpkgs.nixlore.dev>
In-Reply-To: <319205@nixpkgs.nixlore.dev>
References: <319205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319205#issuecomment-2162898974
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the problem, meta.platforms depends on code that can give a warning. I should be able to fix it quickly, if that really is the issue.
