From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit-kde-agent: update suggests incorrect package
Date: Wed, 05 Mar 2025 09:52:57 +0000
Message-ID: <387246.c2700411267@nixpkgs.nixlore.dev>
In-Reply-To: <387246@nixpkgs.nixlore.dev>
References: <387246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387246#issuecomment-2700411267
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, I do know. I would have submitted a pr if I would have just been able to change that. But the package name is automatically wrongly inferred at https://github.com/NixOS/nixpkgs/blob/e7de44d62a13ba9e45ea5586912d1af16533ec59/pkgs/top-level/aliases.nix#L84 and I was not sure why the old name is still in there
