From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.sphinxcontrib_newsfeed
Date: Thu, 26 Oct 2023 11:55:43 +0000
Message-ID: <263504.c1780966802@nixpkgs.nixlore.dev>
In-Reply-To: <263504@nixpkgs.nixlore.dev>
References: <263504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263504#issuecomment-1780966802
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered this yesterday and bisected the build failure to be introduced in 2b1ad99374ed5af40dd3603b63b12ad11eb19af3. Didn't get to look much further into it
