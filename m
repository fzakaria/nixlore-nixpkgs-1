From: "asarra" <asarra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Sat, 16 Aug 2025 11:17:50 +0000
Message-ID: <344911.c3193596564@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-3193596564
X-GitHub-Login: asarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the solution to my problem.

I set the xdg's mime with a systemd user script to chromium browser. Discord used to hijack http and https mimes. Now I can open any website links without issues from any application.
