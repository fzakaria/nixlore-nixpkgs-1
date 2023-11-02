From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 broken
Date: Thu, 02 Nov 2023 22:28:04 +0000
Message-ID: <265087.c1791649473@nixpkgs.nixlore.dev>
In-Reply-To: <265087@nixpkgs.nixlore.dev>
References: <265087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265087#issuecomment-1791649473
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on Wayland? Try applying https://github.com/NixOS/nixpkgs/pull/262437, that should fix it.
