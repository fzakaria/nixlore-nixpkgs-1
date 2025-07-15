From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 25.05: raspberry pi zero 2W firmware won't connect to some access points
Date: Tue, 15 Jul 2025 15:01:17 +0000
Message-ID: <425395.c3073984286@nixpkgs.nixlore.dev>
In-Reply-To: <425395@nixpkgs.nixlore.dev>
References: <425395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425395#issuecomment-3073984286
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the better place for a workaround, yeah, though I am wondering about the pi sd images too. This bug could make bootstrapping nixos on a pi zero that little bit harder; if the workaround doesn't do anything other than reduce performance slightly (I haven't checked yet), then it might be worth having it by default in at least that image?
