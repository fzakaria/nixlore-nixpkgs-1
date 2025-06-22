From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Sun, 22 Jun 2025 09:23:49 +0000
Message-ID: <418136.c2994069807@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2994069807
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the agenix / sops-nix use case, I've added the change to the release notes, as I expect once this change is available, those tools (and I expect plenty of others) will want the prompt to update their documentation to use this new setting rather than just setting `services.openssh.enable`.
