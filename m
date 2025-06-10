From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: state-related "cannot connect to the api" error
Date: Tue, 10 Jun 2025 05:58:00 +0000
Message-ID: <265048.c2957773363@nixpkgs.nixlore.dev>
In-Reply-To: <265048@nixpkgs.nixlore.dev>
References: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048#issuecomment-2957773363
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem for me, even after reboot.  Turns out I needed to `chmod 666 /run/ipfs.sock` and then it started to work.
