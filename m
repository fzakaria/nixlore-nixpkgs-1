From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Sun, 04 Aug 2024 16:52:47 +0000
Message-ID: <326406.c2267604080@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2267604080
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That looks right. Is the package materialx or a different one you’re working on? 

Yes, it's `materialx`.

> I‘m working on a Darwin refactor that changes how the SDKs work quite a bit. I’m looking for test cases if this is one that doesn’t work with `overrideSDK`.
> 
> (I realize this doesn’t help with your problem. What you’re doing should be update the stdenv, but it’s clearly still using the wrong libSystem, which is breaking your build. It may be this is another case that will be fixed once the refactor lands.)

I have time. I just follow your darwin Updates thread in discourse and thought I give it a try. `materialx` (and some packages related to `blender`) benefit from newer frameworks to access hardware based acceleration and I give it a try from time to time :wink: 
Maybe `materialx` would be a good test case. If I can help test stuff, just let me know :+1:
