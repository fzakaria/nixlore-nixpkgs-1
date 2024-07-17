From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fontforge with Python 3.9
Date: Wed, 17 Jul 2024 13:20:23 +0000
Message-ID: <327819.c2233309842@nixpkgs.nixlore.dev>
In-Reply-To: <327819@nixpkgs.nixlore.dev>
References: <327819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327819#issuecomment-2233309842
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to be of help :)

> How you were able to estimate that the installation of monoid might the problem here?

I noticed it as a reverse dependency in the build log @Unverified posted and then saw that it directly depended on fontforge.
