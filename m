From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: Use jdk17 instead of jre
Date: Sat, 28 Oct 2023 00:27:29 +0000
Message-ID: <263758.c1783635513@nixpkgs.nixlore.dev>
In-Reply-To: <263758@nixpkgs.nixlore.dev>
References: <263758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263758#issuecomment-1783635513
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

For backporting, another option could be to apply the fix to the launcher script in the PR here[1], then pulling in an additional JVM isn't needed.  That PR was closed because 4.6.0 got released quickly, but it should work on NixOS 23.05.  Up to you, and thanks.

[1] https://github.com/NixOS/nixpkgs/pull/235096
