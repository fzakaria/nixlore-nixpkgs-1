From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Fri, 13 Jun 2025 14:28:58 +0000
Message-ID: <416356.c2970586269@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2970586269
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is technically not a breaking change since https://github.com/sxyazi/yazi/pull/2752 deprecates `args` in favor of `arg` while maintaining backwards compatibility. This does however introduce a [warning](https://github.com/sxyazi/yazi/pull/2752/files#diff-286346328d60a20f7b3f31106214e663d72dca1dbd7459c67d55e5ced8d03533R157) which persists for a while on the first use of the deprecated API for every new instance of yazi.

![Image](https://github.com/user-attachments/assets/3ba14f20-5f55-4bc2-81f6-cfe39f7255fd)
