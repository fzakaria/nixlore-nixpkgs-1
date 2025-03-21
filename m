From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix broken build on GCC 14
Date: Fri, 21 Mar 2025 01:31:19 +0000
Message-ID: <370753.c2742014726@nixpkgs.nixlore.dev>
In-Reply-To: <370753@nixpkgs.nixlore.dev>
References: <370753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370753#issuecomment-2742014726
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox This PR is about seafile-server, not seahub. And the issue is https://github.com/NixOS/nixpkgs/issues/367976 with pysaml. (Admittedly this PR did originally contain some changes to make the pysaml build pass, though without removing the `broken` flag, and also probably without actually producing a working package.)

[Edi:] See also: https://github.com/NixOS/nixpkgs/pull/381222
