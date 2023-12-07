From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Thu, 07 Dec 2023 08:58:56 +0000
Message-ID: <272610.r1769570369@nixpkgs.nixlore.dev>
In-Reply-To: <272610@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#pullrequestreview-1769570369
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you align your commit messages ( and PR title ) as described in the contribution guidelines?

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

With regard to the changes, could you see if you can replicate the same effect with systemd's `Nice` , `IOSchedulingClass` and `IOSchedulingPriority` service config settings ? This could save of from having to mainting this little logic ourselves.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Scheduling

https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.serviceConfig&from=0&size=50&sort=relevance&type=packages&query=serviceconfig
