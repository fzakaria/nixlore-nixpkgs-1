From: "allsey87" <allsey87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Fri, 26 Apr 2024 11:52:50 +0000
Message-ID: <306953.c2079237654@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2079237654
X-GitHub-Login: allsey87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using an older version of nixpkgs (20.09), my MRE works fine without the `env` prefix. I also checked on the master branch and it seems that the issue is present both there and in 23.11.
