From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: 1.3.3 -> 1.4.0
Date: Fri, 01 Nov 2024 03:29:25 +0000
Message-ID: <352773.c2451225701@nixpkgs.nixlore.dev>
In-Reply-To: <352773@nixpkgs.nixlore.dev>
References: <352773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352773#issuecomment-2451225701
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testt still gets stuck here. Feel free to push to this branch.
```
vm-test-run-kanidm> (finished: sending keys 'kanidm person posix set-password testuser\n', in 0.46 seconds)
vm-test-run-kanidm> client: waiting for Enter new to appear on tty 1
vm-test-run-kanidm> (finished: waiting for Enter new to appear on tty 1, in 1.36 seconds)
vm-test-run-kanidm> client: sending keys 'Password1_cZPEwpCWvrReripJmAZdmVIZd8HHoHcl\n'
vm-test-run-kanidm> (finished: sending keys 'Password1_cZPEwpCWvrReripJmAZdmVIZd8HHoHcl\n', in 0.49 seconds)
vm-test-run-kanidm> client: waiting for Retype to appear on tty 1
