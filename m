From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `aws-sdk-cpp` on `x86_64-darwin`
Date: Fri, 06 Sep 2024 19:29:40 +0000
Message-ID: <340087.c2334687853@nixpkgs.nixlore.dev>
In-Reply-To: <340087@nixpkgs.nixlore.dev>
References: <340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340087#issuecomment-2334687853
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built `master`’s `aws-sdk-cpp` locally on `x86_64-darwin`. It’s either a flaky build or a cursed Rosetta 2 issue. I’m going to try again on the community builder.
