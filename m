From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbg: init at 0.2.0
Date: Sun, 06 Jul 2025 16:46:10 +0000
Message-ID: <371106.c3042197997@nixpkgs.nixlore.dev>
In-Reply-To: <371106@nixpkgs.nixlore.dev>
References: <371106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371106#issuecomment-3042197997
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved it to the by-name overlay. Unfortuantely the version check hook is now broken (thinking it probaably didn't execute previously( because the package is versioned as an unstable package. Looked for a way tto override the version to be checked, but [the reference manual](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) didn't get me anywhere.
