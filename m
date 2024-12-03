From: "nethorne" <nethorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Tue, 03 Dec 2024 08:04:07 +0000
Message-ID: <361095.c2513805803@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2513805803
X-GitHub-Login: nethorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue with lightdm (or ly for that matter) + xmonad when trying to switch to 24.11. My stack trace from the crash also contains glxConvertConfigs when trying to activate X.
