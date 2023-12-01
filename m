From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Fri, 01 Dec 2023 13:15:42 +0000
Message-ID: <271313.c1836102747@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1836102747
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, changing the stdenv on x264 back to 11 doesn't help. That's why it's extremely weird. I'm currently trying the commit before and after the llvm16 bump in order to find out whether it's actually the cause. (Not sure how thorough @jdelStrother was on that but the staging-next it was part of is the cause.)
