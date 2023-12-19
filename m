From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.5p1 -> 9.6p1
Date: Tue, 19 Dec 2023 11:53:45 +0000
Message-ID: <275249.c1862620601@nixpkgs.nixlore.dev>
In-Reply-To: <275249@nixpkgs.nixlore.dev>
References: <275249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275249#issuecomment-1862620601
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that OpenSSH versions before 9.6 are affected by CVE-2023-48795 (MITM downgrade attack), see e.g. [here](https://www.openwall.com/lists/oss-security/2023/12/18/3) and [here](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-48795).
