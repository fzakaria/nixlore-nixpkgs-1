From: "gwennlbh" <gwennlbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xacro: init at 2.0.13
Date: Thu, 22 May 2025 13:31:48 +0000
Message-ID: <409754.c2901244171@nixpkgs.nixlore.dev>
In-Reply-To: <409754@nixpkgs.nixlore.dev>
References: <409754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409754#issuecomment-2901244171
X-GitHub-Login: gwennlbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > as this is a python module and not an application, i'm not sure how to test (import it into a python repl?)
> 
> You already have a pythonImportsCheck for this. If you want to double check that it is working, you can insert a typo in the module name, and you should see a fail

yes, theres a smoke check passing to see if `import xacro` works (i guess thats what importsCheck does), but i wanted to poke around the module

anyways, I managed to figure out how to do this, and contributing to the wiki: https://wiki.nixos.org/wiki/Packaging/Python#Testing_out_a_module_in_a_Python_shell

xacro has [a directory full of fixtures to test it out](https://github.com/ros/xacro/tree/noetic-devel/test), I need to figure out how to run these
