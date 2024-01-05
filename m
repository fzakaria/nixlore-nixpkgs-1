From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Fri, 05 Jan 2024 18:34:22 +0000
Message-ID: <271342.c1879101614@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#issuecomment-1879101614
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For completeness, I think there should also be `options.hardware.cpu.amd.ryzen_smu.package` and `programs.ryzen_monitor_ng.package` Options to change the used Package.

I agree with that.

> Edit: Thinking again i don't know how common it is to override a kernel module using an Option, so a `options.hardware.cpu.amd.ryzen_smu.package` Option could perhaps be skipped.

It can be necessary, specifically for this package, the upstream repository has not been maintained for more than half a year, and there are many different forks scattered everywhere. Adding `package` option may help maintainers and others to select source code from different forks and test its functionality.
