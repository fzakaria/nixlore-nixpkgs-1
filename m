From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils looks for its config file at ${pkgs.mailutils}/etc/mailutils.conf instead of /etc/mailutils.conf
Date: Sat, 23 Mar 2024 12:28:21 +0000
Message-ID: <297477.c2016479311@nixpkgs.nixlore.dev>
In-Reply-To: <297477@nixpkgs.nixlore.dev>
References: <297477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297477#issuecomment-2016479311
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, I should have checked unstable. How do you backport? Do you just have to add that label to the PR?
