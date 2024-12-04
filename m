From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Wed, 04 Dec 2024 11:10:54 +0000
Message-ID: <359076.c2517010613@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2517010613
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `systemctl status step-ca.service` or similar should show the user it's running as.
