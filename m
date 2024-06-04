From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: handle $sourceRoot that starts with dash
Date: Tue, 04 Jun 2024 12:38:01 +0000
Message-ID: <317106.c2147432072@nixpkgs.nixlore.dev>
In-Reply-To: <317106@nixpkgs.nixlore.dev>
References: <317106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317106#issuecomment-2147432072
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t 😅
Using `./$path` is a well-known workaround (another one is to `cd -- "$path" && find .` in a subshell).
See also 
https://www.gnu.org/software/findutils/manual/html_mono/find.html#Starting-points:~:text=A%20double%20dash,pass%20arbitrary%20starting%20points%20to%20find%2E
