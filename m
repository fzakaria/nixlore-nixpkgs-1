From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: use more robust directory detection in Bash scripts
Date: Fri, 16 May 2025 02:22:29 +0000
Message-ID: <406229.c2885467356@nixpkgs.nixlore.dev>
In-Reply-To: <406229@nixpkgs.nixlore.dev>
References: <406229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406229#issuecomment-2885467356
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I don't know right now.
I bet the current code can act unexpectedly in fringe cases like symlinks.

On the other hand, my motivations are:

- Defensive programming.

  I believe we should employ a more defensive approach while programming for Bash.  
  In this sense, even if the current code does not fail, we should employ a more robust code.

- Uniformization. 
 
  I have found at least three styles of "this script directory" codes spread around the repo. 
  It would be good if one and only one implementation was used for all of them.
