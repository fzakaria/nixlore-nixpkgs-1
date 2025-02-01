From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not open Mathematica's documentation file
Date: Sat, 01 Feb 2025 08:39:54 +0000
Message-ID: <312742.c2628857534@nixpkgs.nixlore.dev>
In-Reply-To: <312742@nixpkgs.nixlore.dev>
References: <312742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312742#issuecomment-2628857534
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the installer puts the documentation into /usr/share/Wolfram regardless of any targetdir installer parameter specified
