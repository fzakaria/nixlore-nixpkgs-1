From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: init at v0.0.61
Date: Sat, 06 Apr 2024 13:03:14 +0000
Message-ID: <299859.c2041076439@nixpkgs.nixlore.dev>
In-Reply-To: <299859@nixpkgs.nixlore.dev>
References: <299859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299859#issuecomment-2041076439
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto, thanks. I am not affiliated with project and fully agree with your assessment (do not fix nix issues upstream).

Instead of disabling all tests, I simply delete the problematic test in the `patchPhase`.
