From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyd: add test & use systemd LoadCredential
Date: Tue, 12 Mar 2024 22:56:53 +0000
Message-ID: <281904.c1992710135@nixpkgs.nixlore.dev>
In-Reply-To: <281904@nixpkgs.nixlore.dev>
References: <281904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281904#issuecomment-1992710135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ttyd.tests` failed the val for me for missing `nixosTests` import. Proposed the fix as https://github.com/NixOS/nixpkgs/pull/295448
