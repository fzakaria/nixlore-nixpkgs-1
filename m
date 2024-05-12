From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renpy: 8.1.3 -> 8.2.1
Date: Sun, 12 May 2024 20:53:42 +0000
Message-ID: <308576.c2106371710@nixpkgs.nixlore.dev>
In-Reply-To: <308576@nixpkgs.nixlore.dev>
References: <308576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308576#issuecomment-2106371710
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like passing `cython_0` instead of `cython` should work for now (until upstream switches to Cython3)?
