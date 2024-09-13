From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Fri, 13 Sep 2024 11:13:51 +0000
Message-ID: <336609.c2348684946@nixpkgs.nixlore.dev>
In-Reply-To: <336609@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#issuecomment-2348684946
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took care of the `mkEnableOption` formatting issue and the typo, but I would prefer to expand `$ruser` without a default value for now, unless there is an important reason for it. Perhaps we have to revisit this once a few users have started using it in their configurations.
