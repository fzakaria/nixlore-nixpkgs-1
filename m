From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Wed, 29 Apr 2026 16:46:30 +0000
Message-ID: <363992.c4345725580@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-4345725580
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats what signatures and certificates are for, no?

Those only validate that the person with access to the private key is the one that built the binary, not that the binary is itself correct. The XZ utils backdoor for example was never present in the program sources and was instead injected during the github actions build workflow.
