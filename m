From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Wed, 21 May 2025 18:54:45 +0000
Message-ID: <409458.c2898925974@nixpkgs.nixlore.dev>
In-Reply-To: <409458@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#issuecomment-2898925974
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should probably put the test in `passthru.tests`, not in a NixOS test
https://nixos.org/manual/nixpkgs/unstable/#tester-runCommand
