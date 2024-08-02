From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 19:33:12 +0000
Message-ID: <330917.c2266022671@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2266022671
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though, I am against removing existing custom kernels that are being maintained properly, like Xanmod (maintained by @Shawn8901 and the rest) and zen kernel (maintained by @thiagokokada and @JerrySM64). These are updated quite frequently, there are so much a person can do in their free time!

i am neutral in the question of having downstream kernel variants in nixpkgs.
I am trying my best to update the xanmod ones (as i am using that main variant).
Maybe a nice interface for overriding is totally enough (and a welcome goal to keep extending and overriding a good feeling). 
Compiling multiple linux kernels variants is maybe also not the best investment on resources for the build infrastructure (IMHO).

So i am also okay in removing downstream ones from nixpkgs and leave it up to the community for the downstream variants to be maintained (and build).
