From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.2.1 -> 4.2.2
Date: Sat, 21 Dec 2024 14:09:44 +0000
Message-ID: <366871.c2558132713@nixpkgs.nixlore.dev>
In-Reply-To: <366871@nixpkgs.nixlore.dev>
References: <366871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366871#issuecomment-2558132713
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The updated `singularity` executable fails to run the image it builds, but the one on release-24.11 does run the new image.
> 
> Weird... Why do the tests succeed then ?

Because the tests only include image building (`tests.image-hello-cowsay`), not image running.
