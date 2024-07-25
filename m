From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: livebook: doesn't work as a service
Date: Thu, 25 Jul 2024 12:58:06 +0000
Message-ID: <329869.c2250260192@nixpkgs.nixlore.dev>
In-Reply-To: <329869@nixpkgs.nixlore.dev>
References: <329869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329869#issuecomment-2250260192
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to have been described and debugged here: https://github.com/livebook-dev/livebook/issues/2691

The solution is to set `IgnoreSIGPIPE=false` in the systemd service configuration.  I'll mint a PR.
