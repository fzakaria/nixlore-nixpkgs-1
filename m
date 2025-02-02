From: "klockeph" <klockeph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical install fails: error: attribute 'fileSystems."/boot".options' already defined
Date: Sun, 02 Feb 2025 18:00:22 +0000
Message-ID: <378836.c2629493622@nixpkgs.nixlore.dev>
In-Reply-To: <378836@nixpkgs.nixlore.dev>
References: <378836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378836#issuecomment-2629493622
X-GitHub-Login: klockeph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that might have been it. I retried with manual partitioning and that worked fine.
No idea why it wanted to touch the Windows Boot partition in the first place...
