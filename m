From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Wed, 24 Apr 2024 05:05:47 +0000
Message-ID: <271534.c2074036486@nixpkgs.nixlore.dev>
In-Reply-To: <271534@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#issuecomment-2074036486
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like tests are failing on all platforms on except x86_64-linux - not sure about the format-string test failures on darwin, but linking hello world in the tests seems to fail on aarch64-linux
