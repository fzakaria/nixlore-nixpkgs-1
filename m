From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tests: switch_root() with testing.initrdBackdoor doesn't always detect root switch
Date: Tue, 26 Mar 2024 21:50:41 +0000
Message-ID: <299303.c2021533768@nixpkgs.nixlore.dev>
In-Reply-To: <299303@nixpkgs.nixlore.dev>
References: <299303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299303#issuecomment-2021533768
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have logs here with systemd LogLevel=debug turned on: https://github.com/boinkor-net/hoopsnake/actions/runs/8443284390/job/23126557907?pr=18#step:5:7069 - same issue as above, and it seems to reproduce more reliably with systemd debug logging.
