From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebang` gives wrong results for `env -S`
Date: Thu, 22 Feb 2024 03:02:56 +0000
Message-ID: <286626.c1958572170@nixpkgs.nixlore.dev>
In-Reply-To: <286626@nixpkgs.nixlore.dev>
References: <286626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286626#issuecomment-1958572170
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to replicate on master branch, and added a failing unit test

unfortunatly, my bash skills aren't quite good enough to figure out what's going on here, seems pretty severe though
