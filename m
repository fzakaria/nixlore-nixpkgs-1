From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 17:04:49 +0000
Message-ID: <356622.c2491801097@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2491801097
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oddly, rebased the branch against nixos-unstable and built it again without errors, I can't reproduce the errors you got locally.

![2024-11-21_12-03](https://github.com/user-attachments/assets/d4975675-f224-452f-84c0-2b3e036daa14)

got any other clue of what might be going on?

btw, I do have the feeling that I'm building it wrong locally and that is why works here but not for you, I'm using ```$ nix-build -A pyfa```, should I add any other param or use any other command to build it?
