From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-esr: bring back patches dropped by accident
Date: Sat, 21 Jun 2025 07:54:39 +0000
Message-ID: <418659.c2993446140@nixpkgs.nixlore.dev>
In-Reply-To: <418659@nixpkgs.nixlore.dev>
References: <418659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418659#issuecomment-2993446140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the patches aren't sufficient to fix the darwin builds right now, I think it's better to keep them like this.  And as a bonus, we avoid rebuild for -esr on linux since the previous PR.
