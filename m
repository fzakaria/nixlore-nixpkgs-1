From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rspamd (on aarch64-linux)
Date: Thu, 02 Jan 2025 09:19:11 +0000
Message-ID: <370123.c2567473651@nixpkgs.nixlore.dev>
In-Reply-To: <370123@nixpkgs.nixlore.dev>
References: <370123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370123#issuecomment-2567473651
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could also look into packaging vectorscan (the portable fork of hyperscan). The patch is still needed for users who prefer to not use either.
