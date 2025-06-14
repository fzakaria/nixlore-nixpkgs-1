From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 14 Jun 2025 09:56:39 +0000
Message-ID: <379731.c2972565020@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2972565020
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have removed the extraInit stuff

Stupid question: Do you think it appropriate for me to re-add the `extraInit` to the budgie module, the mate module and the cinnamon module, which are not systemd managed and this PR does not work without it from my testing?

Edit: Let me do it. https://github.com/NixOS/nixpkgs/pull/416878
