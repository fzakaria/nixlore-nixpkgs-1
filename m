From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: set proper path to `passwd`
Date: Thu, 02 May 2024 00:49:26 +0000
Message-ID: <308376.c2089350962@nixpkgs.nixlore.dev>
In-Reply-To: <308376@nixpkgs.nixlore.dev>
References: <308376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308376#issuecomment-2089350962
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hah, speedy! Dupe of my MR #308325 but this looks like it might be better?

Actually if using the setuid wrapper allows socket activated user sshd services (`sshd@.service`) to change the password then #308325 is preferable.
