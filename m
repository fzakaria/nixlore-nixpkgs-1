From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 5.25.0.10024 -> 5.26.2.10099
Date: Wed, 18 Jun 2025 05:22:14 +0000
Message-ID: <417258.c2982728411@nixpkgs.nixlore.dev>
In-Reply-To: <417258@nixpkgs.nixlore.dev>
References: <417258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417258#issuecomment-2982728411
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz as a new contributor, i'm not really sure what to do about that github bot's comment. when you target this branch, does it normally already live on master and it tries to cherry pick from master?

Yup indeed, but as mentioned in the other PR, we have a good reason to directly target release-25.05 for this (due to the source build landing in unstable). As mentioned by the comment though, it's not a blocker. I'll test the update today and merge once everything appears in order.
