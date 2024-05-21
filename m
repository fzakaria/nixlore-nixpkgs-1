From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Tue, 21 May 2024 08:42:48 +0000
Message-ID: <312536.c2122091344@nixpkgs.nixlore.dev>
In-Reply-To: <312536@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#issuecomment-2122091344
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, have you tried running PatchELF/using `autoPatchelfHook` instead? FHS envs should only be used in the case of absolute last resort when we couldn't coerce proprietary packages to cooperate
