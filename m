From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: mtu setting for veths
Date: Tue, 21 Oct 2025 19:29:52 +0000
Message-ID: <406339.c3429132390@nixpkgs.nixlore.dev>
In-Reply-To: <406339@nixpkgs.nixlore.dev>
References: <406339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406339#issuecomment-3429132390
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored the entire PR to the new quoting style (i.e. more bashisms), and also removed a deprecation warning.
The test is passing just fine (and properly caught an error I introduced in the refactoring).

ping @ElvishJerricco @Ma27 (going by the people mentioned in other PRs on the same files)
