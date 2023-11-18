From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: use latest shapely
Date: Sat, 18 Nov 2023 14:49:25 +0000
Message-ID: <268277.c1817528341@nixpkgs.nixlore.dev>
In-Reply-To: <268277@nixpkgs.nixlore.dev>
References: <268277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268277#issuecomment-1817528341
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a kikit user, but I am one of the shapely package maintainers.

I don't think that keeping some random, not maintained copy of dependency (shapely 1.8.4 is not even the latest 1.8.x version) inside of a package is a good practice. 

If you are really sure that we can't trust kikit's tests, maybe the better solution is to package shapely 1.8.5 as part of shapely package. Then you can just use it and it will be maintained together with the latest version. I can do that for you if you agree. In this way it can be used by others as well.
