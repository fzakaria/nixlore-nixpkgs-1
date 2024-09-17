From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Enable cgroups delegation
Date: Tue, 17 Sep 2024 08:03:01 +0000
Message-ID: <339310.c2354822291@nixpkgs.nixlore.dev>
In-Reply-To: <339310@nixpkgs.nixlore.dev>
References: <339310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339310#issuecomment-2354822291
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for checking @arianvp. For reference, since there are a lot of similarities, here is what the Docker service looks like: https://gist.github.com/zimbatm/acec1b6f4e970d52b42dc0b761f9d114 . More specifically, it sets `KillMode=process` and `OOMScoreAdjust=-500`.
