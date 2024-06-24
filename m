From: "covert8" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frr: staticd config not working at first startup after boot
Date: Mon, 24 Jun 2024 07:13:03 +0000
Message-ID: <316163.c2185776901@nixpkgs.nixlore.dev>
In-Reply-To: <316163@nixpkgs.nixlore.dev>
References: <316163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316163#issuecomment-2185776901
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing the mgmt config seems to use a different syntax and /etc/frr/mgmt.conf seems unrelated to routing.
The integrated config should be easy to handle as every .conf should just be appended to /etc/frr/frr.conf.
But as you said the startup had to be reworked
