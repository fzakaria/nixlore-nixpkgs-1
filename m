From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: explictly check that stage1 systemd is enabled
Date: Fri, 04 Oct 2024 16:42:12 +0000
Message-ID: <346402.r2348504688@nixpkgs.nixlore.dev>
In-Reply-To: <346402@nixpkgs.nixlore.dev>
References: <346402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346402#pullrequestreview-2348504688
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. If we do want to support scripted stage 1, we should probably run userborn as part of the activation script.
But the current situation can lead to unpleasant surprises.

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
