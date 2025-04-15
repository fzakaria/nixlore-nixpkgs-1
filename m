From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove redundant policy
Date: Tue, 15 Apr 2025 11:53:47 +0000
Message-ID: <398811.c2804793443@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811#issuecomment-2804793443
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, yes. The policies are not merged. But I don't think we should switch to the distribution policy for that. It sounds like a problem of librewolf itself. It doesn't work with system-wide policy. That's not a problem of this module. If you change the policy to distribution wide, then the policy doesn't work for other firefox installation.
