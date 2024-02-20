From: "ScatteredRay" <ScatteredRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Tue, 20 Feb 2024 19:13:27 +0000
Message-ID: <289187.c1954893099@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1954893099
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think to address this on your branch it would make sense to rebase your work onto a some state of master where all the dependencies of ROCm properly build.

Happy, to do a rebase. I can possibly find the last version that libjpeg-turbo built on, but not sure if there is any reasonable way to find a version that builds all dependents?

> I would like to have one of our branches in a state where everything builds, but it's a pain to test this since I only have 64 GB of RAM on my primary machine right now.

By everything, do you mean everything everything? Or all dependents? I have ~190GBs locally, so could possibly leave something running overnight.

> Maybe it makes sense to move this out of the draft stage or do whatever else is required so that hydra can try building it

Sounds like I should move this out of draft after I find a rebase target? Sounds good to me.
