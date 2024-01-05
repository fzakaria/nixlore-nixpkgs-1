From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Fri, 05 Jan 2024 16:47:33 +0000
Message-ID: <271342.r1806381373@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#pullrequestreview-1806381373
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For completeness, I think there should also be `options.hardware.cpu.amd.ryzen_smu.package` and `programs.ryzen_monitor_ng.package` Options to change the used Package.

Edit: Thinking again i don't know how common it is to override a kernel module using an Option, so a `options.hardware.cpu.amd.ryzen_smu.package` Option could perhaps be skipped.
