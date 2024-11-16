From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: stdenv.is -> stdenv.hostPlatform.is
Date: Sat, 16 Nov 2024 05:57:17 +0000
Message-ID: <356363.c2480422758@nixpkgs.nixlore.dev>
In-Reply-To: <356363@nixpkgs.nixlore.dev>
References: <356363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356363#issuecomment-2480422758
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unsure about the second commit here. Is it going to work with cross?

~It should work I suppose, the checks needs to be enabled on the build machine, not on the host machine where it would run.~

OKAY I fundamentally misunderstood I believe, let's change it back to hostPlatform
