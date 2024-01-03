From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Wed, 03 Jan 2024 14:46:02 +0000
Message-ID: <277620.c1875487471@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1875487471
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I believe ofborg-eval fails because of `nixosTests.ssh-agent-auth` hitting the warning.
Corrected that.
