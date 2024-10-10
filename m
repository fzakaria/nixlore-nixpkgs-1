From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 23:30:22 +0000
Message-ID: <347805.c2406221704@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2406221704
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default cannot be a value not allowed by the `type`. If the user needs to input some value, I recommend setting the default to an empty list (`[ ]`) and adding an evaluation warning if the option hasn't been changed by the user.
