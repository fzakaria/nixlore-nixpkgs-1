From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: init at v0.0.61
Date: Fri, 05 Apr 2024 13:48:57 +0000
Message-ID: <299859.c2039853541@nixpkgs.nixlore.dev>
In-Reply-To: <299859@nixpkgs.nixlore.dev>
References: <299859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299859#issuecomment-2039853541
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto: How did it fail? I believe that the derivation suffers from https://github.com/NixOS/nixpkgs/issues/8567.
Either we can disable the tests, thus can rely on the source archive instead of the git repository or fix the tests upstream so that they do not rely on the project repository itself any longer but create one instead in some temp directory.
