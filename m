From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Tue, 31 Dec 2024 10:13:48 +0000
Message-ID: <368924.c2566314368@nixpkgs.nixlore.dev>
In-Reply-To: <368924@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#issuecomment-2566314368
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question to anybody in the know :
When checking the ofborg tests logs I see the following error
```Cannot nix-instantiate `obs-studio-plugins.distroav.passthru.tests` because:
error: attribute 'tests' in selection path 'obs-studio-plugins.distroav.passthru.tests' not found```

My understanding of the passthru.tests function is that it checks that the other package can be built with the current one as a dependency or something like that.
e.g : Can I build obs-studio-plugins.distroav which depends on ndi-6 ?

So here as it's failing I'm wondering 2 things :

* Did I understand incorrectly how I should write this ? I saw this test written exactly like that for other packages so I figured it was okay
* Is that test really necessary in the end ? I guess it's nice to have but can be omitted without much risk

Cheers for the new year's eve :beers:
