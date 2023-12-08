From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Fri, 08 Dec 2023 13:47:41 +0000
Message-ID: <272426.c1847190291@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1847190291
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only failing in case resolved is enabled (which happens automatically when enabling networkd). If I also add `services.resolved.enable = false;` to the test does succeed.
