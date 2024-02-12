From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-image: ERROR: cptofs failed. diskSize might be too small for closure
Date: Mon, 12 Feb 2024 12:19:17 +0000
Message-ID: <263676.c1938574014@nixpkgs.nixlore.dev>
In-Reply-To: <263676@nixpkgs.nixlore.dev>
References: <263676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263676#issuecomment-1938574014
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have /tmp on a tmpfs? if yes that is probably running full? or maybe the VM is running out of memory
