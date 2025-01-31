From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 31 Jan 2025 23:23:00 +0000
Message-ID: <374944.c2628558223@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2628558223
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last wafer-thin change -- the cli command was opening `installPhase` due to a mistaken interpretation of `"$@"`. Escaped the $ and all works. 

Now I get to find other apps using that approach and see if they exhibit the same bug.
