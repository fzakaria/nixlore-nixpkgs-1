From: "da-luce" <da-luce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 16:28:32 +0000
Message-ID: <373316.c2587594218@nixpkgs.nixlore.dev>
In-Reply-To: <373316@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#issuecomment-2587594218
X-GitHub-Login: da-luce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` is being weird due to the OfBorg failure, but that can be ignored.

@SigmaSquadron, could you clarify why it's safe to ignore this failure? My initial suspicion is that `xxd` might not have generated a valid header due to some unexpected behavior on the Linux build. Since I'm not very familiar with OfBorg or Nix, could you provide some guidance on how to begin debugging this?
