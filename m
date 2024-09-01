From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Sun, 01 Sep 2024 21:37:18 +0000
Message-ID: <338842.c2323506011@nixpkgs.nixlore.dev>
In-Reply-To: <338842@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#issuecomment-2323506011
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I missed a lot of things.

The missing data dir is fixed by using the option `-d /existing/dir`. I've started to write a module to make running this easier.
