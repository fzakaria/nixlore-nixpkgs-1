From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `texlive` does not properly create all outputs in its multi-output-drv
Date: Sat, 20 Jan 2024 16:15:03 +0000
Message-ID: <282369.c1902165148@nixpkgs.nixlore.dev>
In-Reply-To: <282369@nixpkgs.nixlore.dev>
References: <282369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282369#issuecomment-1902165148
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I guess we should merge #270232 and hope it doesn't introduce new bugs.

(I really wish man page handling weren't so coupled with multioutput derivations. It's the wrong model for TeX Live.)
