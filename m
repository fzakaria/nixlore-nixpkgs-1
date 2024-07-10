From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Wed, 10 Jul 2024 11:54:38 +0000
Message-ID: <316536.c2220319333@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2220319333
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i just tested nodriver and.. OMG

This thing flies away with how fast it can go. UC is a joke compared to this performance-wise. 
Not sure if it fits every use case that exists for UC, there probably are some things that wont work easily or at all, but at least all the things i ever tried with the original UC work fine apparently. 

And it also seems to work very well. I tested it in an FHS through vscode-fhs and without FHS by just using Konsole, both worked flawlessly. 
So yeah, i would be more than happy to have this as a solution. UC is nice and all, and there are some things out there that use it and that i cant easily switch over, but i wanted UC mostly for things i make for myself and by myself, so im more than happy to switch to a faster and easier and async compatible alternative.
For everything i didnt make i can either rewrite some parts to work with nodriver, or alternatively i can still just run it in a VM or Docker container or something like that. 

How are doing for freetime that you want to spend on nodriver? If you are low on time, im happy to start and add you as maintainer alongside me. I have never made a nix package before, but nodriver seems like any other python package from how it works and what it needs, so i think this shouldnt be too hard. 
In case you would like me to start working on it, do you know what the stance is on setting it up in a way that it gets chromium as a dependency? Without chrome, or chromium, or something like it that package would have no use at all, but i dont think thats within the scope of a python package on nix. So unless you are like "great idea, i dont see why not" i will probably not do that.
