From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympa: 6.2.74 -> 6.2.76
Date: Fri, 07 Feb 2025 18:38:48 +0000
Message-ID: <379255.c2643708858@nixpkgs.nixlore.dev>
In-Reply-To: <379255@nixpkgs.nixlore.dev>
References: <379255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379255#issuecomment-2643708858
X-GitHub-Login: SlothOfAnarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.UnicodeUTF8` is missing as [dependency since upgrading to 6.2.74](https://github.com/sympa-community/sympa/releases/tag/6.2.74), please consider including it in this PR
