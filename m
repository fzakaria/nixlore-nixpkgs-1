From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Fri, 02 May 2025 16:57:14 +0000
Message-ID: <402019.c2847685747@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#issuecomment-2847685747
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was working on ROS stuff at https://github.com/NixOS/nixpkgs/pull/355629, but it stalled because it was noted that ROS is pretty actively developed. If you want I can restart the effort.

AFAIK `basalt` is not required. It's optional dependency, though would love to make it work. However, first I'd focus just on DAI and then on the ROS ecosystem and finding way to package `basalt`.

Would like to do one more pass of the DAI package and mark the optional stuff and split package into multiple outputs.

Also it might be work to make two definitions - one that does not have dependencies on GUI stuff (good for containers) and then full blown implementation.
