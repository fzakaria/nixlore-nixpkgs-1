From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu fails to start when told to use bridged networking.
Date: Wed, 15 May 2024 18:00:57 +0000
Message-ID: <311807.c2113135534@nixpkgs.nixlore.dev>
In-Reply-To: <311807@nixpkgs.nixlore.dev>
References: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807#issuecomment-2113135534
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried connecting to the VM in ways other then the graphical console like connecting bia TTY? You can run `ps -A | grep nixos` to see if the VM is running. Sorry, I don't terribly know what's going on with this issue.
