From: "MrAwesome1996" <MrAwesome1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lsb_release with name corrected
Date: Fri, 30 Aug 2024 10:26:58 +0000
Message-ID: <338287.c2320776329@nixpkgs.nixlore.dev>
In-Reply-To: <338287@nixpkgs.nixlore.dev>
References: <338287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338287#issuecomment-2320776329
X-GitHub-Login: MrAwesome1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, maybe I'm wrong here. Often, the name of the package is the same as the name of the program it's meant to install, so I was sure it was by accident that the package name uses a dash while the program name uses an underscore. It's a subtle difference that took me a long time to notice when I was trying to add lsb_release to my configuration (I kept adding "lsb_release" which does _not_ exist. I should have added "lsb-release").

My thinking with this request was to leave the existing package as-is so as not to break anybody's configuration, but add another where the package has the exact same name as the program (with an underscore). 

If I'm mistaken and there's a good reason for the difference, then apologies for the erroneous request. Maybe instead it would be helpful to highlight the subtle difference in the package description?
