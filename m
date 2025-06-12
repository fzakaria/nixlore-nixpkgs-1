From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.sway: nagbar test failure on aarch64-linux
Date: Thu, 12 Jun 2025 20:56:57 +0000
Message-ID: <416217.c2968133192@nixpkgs.nixlore.dev>
In-Reply-To: <416217@nixpkgs.nixlore.dev>
References: <416217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416217#issuecomment-2968133192
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that the channel is on a 6 days old commit now, I'd say that for the short term we have two options: use the old sway or use the new sway (i.e. skip that part of the test somehow or make it not channel-blocking).
