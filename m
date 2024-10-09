From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Wed, 09 Oct 2024 02:08:59 +0000
Message-ID: <342188.c2401130214@nixpkgs.nixlore.dev>
In-Reply-To: <342188@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#issuecomment-2401130214
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: availableOn

You can take this one step further if you have the deps declared with the option and automatically apply it to all packages and decide the default on that.

I had considered doing something like this for ffmpeg too but IIRC it was too costly in eval time for questionable benefit.

I had even gone one step further and tryEval'd the toString of the drv in order to catch any sort of eval failure, including transitive ones.
