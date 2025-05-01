From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL: replace SDL with SDL_compat
Date: Thu, 01 May 2025 21:42:41 +0000
Message-ID: <389106.c2845845704@nixpkgs.nixlore.dev>
In-Reply-To: <389106@nixpkgs.nixlore.dev>
References: <389106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389106#issuecomment-2845845704
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hheretic` regressed and lost `libGL`/`libGLU`, proposed the addition as:
- https://github.com/NixOS/nixpkgs/pull/403458
