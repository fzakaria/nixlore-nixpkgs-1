From: "Johny-LPM" <Johny-LPM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] supergfxctl-plasmoid: init at 2.0.0
Date: Thu, 30 May 2024 22:12:03 +0000
Message-ID: <315196.c2140938018@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196#issuecomment-2140938018
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for all your comments! As you can see, it's my first time contributing, so I'll be sure to keep all your suggestions in mind for the future. 
That being said, I wasn't aware gcc was part of stdenv, so that's off. Didn't know about the "pname" issue, many of my sources were packages I looked up that are already present in the repos that also used the same structure, but understood! I'll also be sure to keep in mind the better practice for hashes and revisions in mind. 
Furthermore, indeed the buildPhase wasn't necessary, but makeFlags (which I actually wasn't even aware of, as an option) didn't appear to be needed either! I've now tested without either and it seems that the defaults are fine. Cmake is still needed though.
Moreover, after other packages I've since been experimenting with had different deps needed, some more necessary and others unnecessary from upstream projects, I've further tested with removing packages from the buildInputs until I arrived at what seems to be the minimal amount, shaving off the rest that seemingly wasn't actually required.
In any case, thank you so much for everything! If there are any further suggestions for improving, be it the package or just the practices for packaging software, I'll be sure to absorb as much as possible!
