From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Make all systemd unit scripts work with enableStrictShellChecks enabled
Date: Sun, 12 Oct 2025 07:32:54 +0000
Message-ID: <349572.c3394027979@nixpkgs.nixlore.dev>
In-Reply-To: <349572@nixpkgs.nixlore.dev>
References: <349572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349572#issuecomment-3394027979
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to get a list of unit scripts which don't conform to ShellCheck yet? For example, is there some way to set `systemd.enableStrictShellChecks` and build *all* the unit script ShellChecks?
