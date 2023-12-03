From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Sun, 03 Dec 2023 21:25:40 +0000
Message-ID: <271863.c1837605057@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1837605057
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas thanks a bunch.

With cuda we'll have to see how much it bloats closure size. Is it actually required though? HW transcode should only require cuvid, no?

I don't think you need opencl to HW transcode either.

Most of the other stuff is either unimportant, should be enabled in headless too or is proprietary AFAICT.

We could also think about making jellyfin's fork a regular variant of the ffmpeg package.
