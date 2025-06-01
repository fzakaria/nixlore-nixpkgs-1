From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: check udev rules outputs in installCheckPhase
Date: Sun, 01 Jun 2025 08:20:50 +0000
Message-ID: <412703.c2926799394@nixpkgs.nixlore.dev>
In-Reply-To: <412703@nixpkgs.nixlore.dev>
References: <412703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412703#issuecomment-2926799394
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the comment and commit message.
And yes, we did enable checks for systemd in 35333462dbe1e2304afe85fa0157028d12600163. But those do not actually check installed udev rules outputs and don't check the udevadm functionality that `udevCheckHook` relies on.
