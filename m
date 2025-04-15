From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove redundant policy
Date: Tue, 15 Apr 2025 14:18:14 +0000
Message-ID: <398811.c2805348874@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811#issuecomment-2805348874
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the system-wide policy overrides the distribution-wide policy, the DisableAppUpdate set in the wrapper doesn't take effect when the policies in the module is used.
