From: "irisjae" <irisjae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM upgrade (?) broke empty password logins
Date: Fri, 03 Jan 2025 12:37:25 +0000
Message-ID: <297920.c2569160558@nixpkgs.nixlore.dev>
In-Reply-To: <297920@nixpkgs.nixlore.dev>
References: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920#issuecomment-2569160558
X-GitHub-Login: irisjae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do empty password logins actually work? I've tried with 24.05, and 24.11, and neither seem to work. (By the way, the files from the quoted commit #298994 is only present in 24.05? It seems that the PAM directories don't exist anymore, I wonder why.)
