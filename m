From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM upgrade (?) broke empty password logins
Date: Fri, 29 Mar 2024 12:16:01 +0000
Message-ID: <297920.c2027170537@nixpkgs.nixlore.dev>
In-Reply-To: <297920@nixpkgs.nixlore.dev>
References: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920#issuecomment-2027170537
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream merged empty password handling fix as https://github.com/linux-pam/linux-pam/pull/784

Updated https://github.com/NixOS/nixpkgs/pull/298994 to include upstream fix instead.
