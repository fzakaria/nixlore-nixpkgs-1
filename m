From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: restore local sudo functionality
Date: Sat, 14 Jun 2025 10:58:05 +0000
Message-ID: <416616.c2972612864@nixpkgs.nixlore.dev>
In-Reply-To: <416616@nixpkgs.nixlore.dev>
References: <416616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416616#issuecomment-2972612864
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rip off the bandaid and name it `--use-sudo`. I think we should also deprecate and eventually get rid of `--use-remote-sudo` in favor of the new flag.
