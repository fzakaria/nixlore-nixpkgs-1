From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 01 Jul 2025 12:54:40 +0000
Message-ID: <421352.c3023902160@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#issuecomment-3023902160
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! (Github doesn't show me the code reference you commented on yet - does it show up on your end?) 

Compilation isn't necessary for this release, as there are two ways to run Kurve, with or without the compiled c++ lib. 
This packaging attempt focuses on the path without the compiled lib, thus making the two websocket imports runtime dependencies. (When going with the c++ route, the runtime dependencies wouldn't be necessary, but this derivation would become much more involved.) 

More context is in the reddit discussion. Reading this is optional, as I think I summarized it okey. https://www.reddit.com/r/kde/comments/1lla8hy/comment/n0iknog/
