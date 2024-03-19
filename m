From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox NixExtensions no longer works after upgrading to 23.11
Date: Tue, 19 Mar 2024 01:26:34 +0000
Message-ID: <273509.c2005566000@nixpkgs.nixlore.dev>
In-Reply-To: <273509@nixpkgs.nixlore.dev>
References: <273509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273509#issuecomment-2005566000
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiaraGrouwstra Here is the solution I came up with but with that you'll be compiling Firefox so its not a great experience - https://github.com/jshcmpbll/jsh-nix/blob/efbf8e238fa71033be31d7de7929e46685ddb792/dots/pkgs.nix#L3-L41
