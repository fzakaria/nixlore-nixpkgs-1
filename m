From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Tue, 07 Jan 2025 23:34:45 +0000
Message-ID: <369915.c2576424780@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#issuecomment-2576424780
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't mangohud also be included as a runtime dependency along with gamemode?

This is a good point, and I'll look into doing that today. Curiously, as of the latest commit in this PR, gamemode and mangohud support doesn't work on either PolyMC or PrismLauncher, both reporting that they "could not be found on your system." I'm going to investigate how the underlying code behind this finds it and possibly fix this for both launchers.

cc: @Scrumplex
