From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Thu, 07 Mar 2024 19:45:54 +0000
Message-ID: <291040.c1984306822@nixpkgs.nixlore.dev>
In-Reply-To: <291040@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#issuecomment-1984306822
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had the same issue when running on GitHub actions, it was fine the second time I ran it? I'll look into it, but it's a bit difficult since it doesn't happen locally or even consistently.

Some quick research makes me think it is something to do with `setuptools`, maybe it should be somewhere else rather than `propagatedBuildInputs`? Still very strange that it isn't always an issue.
