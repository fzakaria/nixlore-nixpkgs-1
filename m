From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-24.05 iteration 2 - 2024-07-11
Date: Tue, 16 Jul 2024 08:07:47 +0000
Message-ID: <326357.c2230281139@nixpkgs.nixlore.dev>
In-Reply-To: <326357@nixpkgs.nixlore.dev>
References: <326357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326357#issuecomment-2230281139
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to pull in https://github.com/NixOS/nixpkgs/pull/327450 still ?  It  backports quite a few bugfixes. Currently at work around 60% of our fleet fails to boot reliably due to a systemd bug that's fixed in 255.9 and would be a shame if it would take another month before it lands.
