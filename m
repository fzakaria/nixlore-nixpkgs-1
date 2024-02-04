From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: development/tools/devpi-server: No module named 'py'
Date: Sun, 04 Feb 2024 03:29:01 +0000
Message-ID: <286156.c1925566523@nixpkgs.nixlore.dev>
In-Reply-To: <286156@nixpkgs.nixlore.dev>
References: <286156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286156#issuecomment-1925566523
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, it seems like `py` is now a runtime dependency of `devpi-server`. i've created a PR, you can use the changes there as a hotfix.
