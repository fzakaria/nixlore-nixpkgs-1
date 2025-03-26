From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Wed, 26 Mar 2025 10:55:09 +0000
Message-ID: <317496.c2754003933@nixpkgs.nixlore.dev>
In-Reply-To: <317496@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#issuecomment-2754003933
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Tested on two different boxes which passed - I'm hoping that the `network-online.target` guard is enough to stop the flakiness here.
