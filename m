From: "Kumm-Kai" <Kumm-Kai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mark python3Packages.krb5 broken and fix requests-kerberos on Darwin
Date: Tue, 27 Aug 2024 07:48:57 +0000
Message-ID: <337576.c2311806716@nixpkgs.nixlore.dev>
In-Reply-To: <337576@nixpkgs.nixlore.dev>
References: <337576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337576#issuecomment-2311806716
X-GitHub-Login: Kumm-Kai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `requests-kerberos` now works on `aarch64-darwin`.
The package where I've noticed the broken build `openstack-client` now also successfully builds again.
However, I don't authenticate to OpenStack using Kerberos, so I can't confirm if that still works.

Thanks for the quick fix ❤️
