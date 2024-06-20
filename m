From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 16:09:39 +0000
Message-ID: <320288.c2181064872@nixpkgs.nixlore.dev>
In-Reply-To: <320288@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#issuecomment-2181064872
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should give an error (when possible) regarding invalid configurations.

I disagree that the configuration would be invalid. That being said, there seems to be a consensus that it *is* somehow invalid. While I don't completely understand the rationale for it, for the time being I'll switch to assertions.
