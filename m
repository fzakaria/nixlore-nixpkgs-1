From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: Ignore newline at end of password file
Date: Sat, 18 Nov 2023 14:03:33 +0000
Message-ID: <266746.c1817517916@nixpkgs.nixlore.dev>
In-Reply-To: <266746@nixpkgs.nixlore.dev>
References: <266746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266746#issuecomment-1817517916
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this break users who have significant whitespace in their pw?

I know I've accidentally had whitespace in passwords in some applications, and they've been sensitive to when I trimmed them.
