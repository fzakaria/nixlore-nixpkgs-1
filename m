From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Wed, 10 Dec 2025 20:02:32 +0000
Message-ID: <398625.c3638749227@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-3638749227
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not reproduce for regular ffmpeg.

Did you tried with
> gcc.{arch,tune} = "skylake"

?
