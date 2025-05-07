From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.lldb: use debugserver on Darwin
Date: Wed, 07 May 2025 11:57:28 +0000
Message-ID: <374846.c2858303803@nixpkgs.nixlore.dev>
In-Reply-To: <374846@nixpkgs.nixlore.dev>
References: <374846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374846#issuecomment-2858303803
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can’t generate certificates during the build and add them to the system keychain. It’s impure.
