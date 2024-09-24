From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 24 Sep 2024 16:05:21 +0000
Message-ID: <324127.c2371721874@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2371721874
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ISibboI This is probably because of the service hardening I did in the first version. You will have to add your directory to a `ReadWritePaths` directive for the relevant systemd units to make it work
