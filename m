From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 13:54:06 +0000
Message-ID: <340088.c2334112091@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334112091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where are you getting a week from?

Sorry, this might have been slightly overestimated. But I have encountered this failure several times those past few days.
Of course, before submitting the build failure issue, I have retried the build several times on the darwin builder.

Maybe this package simply does not build succesfully on the remote darwin builder and I had never noticed it because of it being properly cached on `hydra`.
Do you actually think this is a false positive ? I unfortunately do now own an `x86_64-darwin` system to test this.
