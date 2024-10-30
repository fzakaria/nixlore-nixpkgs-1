From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Wed, 30 Oct 2024 09:09:57 +0000
Message-ID: <343246.c2446264244@nixpkgs.nixlore.dev>
In-Reply-To: <343246@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#issuecomment-2446264244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I was able to make it build in the end.
However, I am not sure that the `cuda-native-redist` and `cuda-common-redist` are as lean as they can be.
Can you double check my changes @SomeoneSerge please ?
