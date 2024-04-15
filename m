From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 19:07:10 +0000
Message-ID: <303846.c2057615589@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057615589
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't test gyro since it gets upset after suspending, but everything else seems to work well

Somebody needs to look into that. GPD 4 has the same issue. Other devices (such as the Ally) do not. Maybe its bmi260 related I do not know. A combination of hrtrigger and that. We know that doing `rmmod` before suspend and `modprobe` after fixes it.
