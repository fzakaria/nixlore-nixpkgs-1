From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sat, 13 Apr 2024 08:09:39 +0000
Message-ID: <302688.r1999183862@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#pullrequestreview-1999183862
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I just noticed if `services.openssh.extraConfig = "KerberosAuthentication = yes";` is added to the machine config in nixosTests.openssh, then the test still passes. I had expected that would fail to build, due to the assertion.

Any ideas what's going on there?
