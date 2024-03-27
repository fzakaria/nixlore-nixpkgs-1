From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: enable darwin
Date: Wed, 27 Mar 2024 08:51:13 +0000
Message-ID: <299326.c2022234184@nixpkgs.nixlore.dev>
In-Reply-To: <299326@nixpkgs.nixlore.dev>
References: <299326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299326#issuecomment-2022234184
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spending time on this, @ianmjones, much appreciated!

Comparing this PR and #293576 it seems the only significant change is use of `stdenv.cc` over `stdenv.cc.cc`, is this correct or are there other changes I missed?
I'd prefer to use #293576—if you don't mind—and went ahead and applied the change above, cleaned up `mainProgram`, and refactored use of `with lib` in `meta` to it.
