From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 0.15.0 -> 1.6.1
Date: Sat, 22 Mar 2025 16:00:39 +0000
Message-ID: <389151.c2745332666@nixpkgs.nixlore.dev>
In-Reply-To: <389151@nixpkgs.nixlore.dev>
References: <389151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389151#issuecomment-2745332666
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I can fix this without testing. If you have time you can checkout it locally to try to fix it.

That is fail, I have created an issue upstream, maybe they can see exactly what the problem is or have suggestions to what I could try.
https://github.com/hongquan/CoBang/issues/118

I have also tested it on my x86_64 desktop and I can get it to work, but I have to pause and unpause the camera a few times and even when the best I can get is a new frame every 5–6 seconds, but in versions `0.15.0` it is a proper video stream.

I don't think we should merge the new version yet.
