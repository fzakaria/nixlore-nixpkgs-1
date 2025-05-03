From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-psw: fix build
Date: Sat, 03 May 2025 18:55:14 +0000
Message-ID: <403984.c2848758238@nixpkgs.nixlore.dev>
In-Reply-To: <403984@nixpkgs.nixlore.dev>
References: <403984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403984#issuecomment-2848758238
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package tests, i.e. NixOS tests for `aesmd`, are still failing, unfortunately.

I was able to track this down to https://github.com/NixOS/nixpkgs/pull/356818 but couldn't figure out the exact cause yet.
