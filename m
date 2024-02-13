From: "justinrubek" <justinrubek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Tue, 13 Feb 2024 03:52:07 +0000
Message-ID: <281009.c1940380321@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1940380321
X-GitHub-Login: justinrubek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue, on https://github.com/NixOS/nixpkgs/commit/d934204. I can start steam using the above workaround (`-cef-disable-gpu`), but the handful of games I've tried have failed to launch because of the DRI3 issue.
