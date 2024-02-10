From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: siege
Date: Sat, 10 Feb 2024 14:26:45 +0000
Message-ID: <286775.c1937020165@nixpkgs.nixlore.dev>
In-Reply-To: <286775@nixpkgs.nixlore.dev>
References: <286775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286775#issuecomment-1937020165
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `stdenv.isDarwin` for the condition? The package only fails to build with Clang 15+ on Darwin, not on Linux.
