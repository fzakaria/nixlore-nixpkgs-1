From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs28-macport: fix eval on release-23.11 caused by #299470
Date: Wed, 27 Mar 2024 12:33:07 +0000
Message-ID: <299473.c2022654822@nixpkgs.nixlore.dev>
In-Reply-To: <299473@nixpkgs.nixlore.dev>
References: <299473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299473#issuecomment-2022654822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this one was missing `-n` parameter to `git cherry-pick`, but it's too late now.  Not so important really.
