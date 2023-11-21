From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Tue, 21 Nov 2023 08:53:47 +0000
Message-ID: <268600.c1820486120@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#issuecomment-1820486120
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm @wegank 's commit solves the build failure. Thanks! May I ask why this problem happens? And why do we need cctools-port?
