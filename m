From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.21.2 -> 1.21.3
Date: Fri, 28 Jun 2024 19:21:56 +0000
Message-ID: <323015.c2197497822@nixpkgs.nixlore.dev>
In-Reply-To: <323015@nixpkgs.nixlore.dev>
References: <323015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323015#issuecomment-2197497822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://web.mit.edu/kerberos/www/krb5-1.21/

>    Fix vulnerabilities in GSS message token handling [CVE-2024-37370, CVE-2024-37371].
>    Fix a potential bad pointer free in krb5_cccol_have_contents().
>    Fix a memory leak in the macOS ccache type.
