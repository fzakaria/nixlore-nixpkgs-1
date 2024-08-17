From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rmsb: fixed build
Date: Sat, 17 Aug 2024 20:41:26 +0000
Message-ID: <299975.c2294980338@nixpkgs.nixlore.dev>
In-Reply-To: <299975@nixpkgs.nixlore.dev>
References: <299975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299975#issuecomment-2294980338
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In retrospect, it may have been a good idea to fix it in nixpkgs. The issue I opened[ has been closed](https://github.com/harrelfe/rmsb/issues/9), and I don't think rstantools was added to LinkingTo. At least I don't see it in [master](https://github.com/harrelfe/rmsb/tree/b71fe3fd1d2375835d30c80d3cff47acda8f2121).
