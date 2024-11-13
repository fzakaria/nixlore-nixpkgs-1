From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd leaks file descriptors
Date: Wed, 13 Nov 2024 13:16:51 +0000
Message-ID: <355205.c2473594899@nixpkgs.nixlore.dev>
In-Reply-To: <355205@nixpkgs.nixlore.dev>
References: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2473594899
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd v257-rc1 fixes it as well. 

And it is not only ssh, it seems every systemd service unit which restarts leaks FDs.
