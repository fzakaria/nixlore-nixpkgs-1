From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Tue, 23 Jan 2024 22:29:21 +0000
Message-ID: <282912.c1907028239@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1907028239
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Tests are still running in ofborg, but could you elaborate whats your use case of running healthchecks.io on darwin would be? Otherwise I'd propose to just restrict it to Linux, as I am not sure it's intended to run on darwin as all? And as there's no macOS server anymore, it might not be too relevant.

The failing test on aarch64-linux is a problem though. /nix/store/iw4fqx70235rv6dazkfcknvhn1qsflmj-python3.11-pytest-django-4.7.0.drv seems to fail in an shutil call https://logs.ofborg.org/?key=nixos/nixpkgs.282912&attempt_id=b5a3302d-3845-4304-b1b0-e1d820f92ee4
