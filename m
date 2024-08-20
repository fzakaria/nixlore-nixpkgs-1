From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Tue, 20 Aug 2024 14:30:38 +0000
Message-ID: <336069.c2299008280@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2299008280
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream issue: wez/wezterm#5990
- Workaround 1: `config.front_end="WebGpu"` (from https://github.com/wez/wezterm/issues/5990#issuecomment-2295721814; originally mentioned in https://github.com/NixOS/nixpkgs/issues/334650#issuecomment-2292424051)
- Workaround 2: use the wezterm from the 24.05 branch (see the linked upstream issues for help)
