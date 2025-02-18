From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-bootc: init at 0.1.2
Date: Tue, 18 Feb 2025 02:49:30 +0000
Message-ID: <376469.c2664487144@nixpkgs.nixlore.dev>
In-Reply-To: <376469@nixpkgs.nixlore.dev>
References: <376469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376469#issuecomment-2664487144
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, the Darwin build is fixed now. I had to add a patch to respect `$HOME` as a user's home directory. I'll ask upstream to see if we can get the patch merged there, but IMO this PR is good to merge as-is.
