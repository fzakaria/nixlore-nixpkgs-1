From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commet: init at 0.2.1
Date: Wed, 18 Feb 2026 20:02:10 +0000
Message-ID: <312520.c3922904124@nixpkgs.nixlore.dev>
In-Reply-To: <312520@nixpkgs.nixlore.dev>
References: <312520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312520#issuecomment-3922904124
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried my hand at updating this PR to 0.4.0, didn't make any progress. I found this little newer package when researching this if anyone else wants to try and attempt it, might help: https://github.com/ckgxrg-salt/ckgpkgs/blob/main/packages/commet-chat/default.nix

My solution do works for 0.3.1, but as for now, simply updating it to 0.4.0 won't work.
The basic idea is to ditch the upstream codegen.dart script and implement it again using bash script in preBuild.

As for why it no longer works in 0.4.0, seems [https://github.com/commetchat/commet/pull/510](https://github.com/commetchat/commet/pull/510) of commet changed their project structure to a flutter workspace, this might be related.
