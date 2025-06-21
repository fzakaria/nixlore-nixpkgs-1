From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 10:49:45 +0000
Message-ID: <418499.c2993517076@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993517076
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for having brought up cgitb because it seems that that made it look like I’m interested in solving a problem with raysession. I am making this PR because for some reason pyliblo’s build failure is causing system rebuilds to fail even for people who don’t depend on it.

Would pinning raysession to 3.12 cause python313Packages.pyliblo to either not exist or succeed compilation? I don’t understand a method by which it could which is why I haven’t tried pinning raysession yet.

Once I get home I will try to pin raysession to see if it fixes pyliblo. If I am late and pyliblo already compiles in the master branch then this PR doesn’t have value and could just be closed
