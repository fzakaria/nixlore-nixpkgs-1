From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `openssh_hnpWithKerberos` is broken after 9.8p1 upgrade
Date: Tue, 13 Aug 2024 21:28:52 +0000
Message-ID: <334154.c2287169500@nixpkgs.nixlore.dev>
In-Reply-To: <334154@nixpkgs.nixlore.dev>
References: <334154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334154#issuecomment-2287169500
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that 9.7p1->9.8p1 change removed the include directive: https://github.com/openssh/openssh-portable/compare/V_9_7_P1...V_9_8_P1 -- so it's not clear to me why this succeeds on linux/FreeBSD and fails on darwin.
