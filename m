From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Wed, 22 May 2024 12:01:29 +0000
Message-ID: <312536.c2124621145@nixpkgs.nixlore.dev>
In-Reply-To: <312536@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536#issuecomment-2124621145
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, have you tried running PatchELF/using `autoPatchelfHook` instead? FHS envs should only be used in the case of absolute last resort when we couldn't coerce proprietary packages to cooperate

I've tried, and got some strange errors `Installer payload initialization failed. This is likely due to an incomplete or corrupt downloaded file.`. I can have another shot though.
