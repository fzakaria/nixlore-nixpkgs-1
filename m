From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Thu, 24 Jul 2025 16:30:43 +0000
Message-ID: <419588.c3114111076@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3114111076
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported? From a quick test on NixOS 25.05, it seems the `run0` command doesn't work
