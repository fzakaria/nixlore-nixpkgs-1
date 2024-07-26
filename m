From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 26 Jul 2024 14:28:18 +0000
Message-ID: <326633.c2252891051@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2252891051
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin is still backed up on ofborg, but I can confirm that it builds on my machine okay, and the rest of it is clear across the board. 
@RossComputerGuy @RaitoBezarius I think this one is ready to go! With any luck, this'll mean that the update bot will be able to consistently keep this up to date, since we won't be manually fixing LLVM dependency issues every few releases.
