From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 22 May 2024 17:17:54 +0000
Message-ID: <290458.c2125366258@nixpkgs.nixlore.dev>
In-Reply-To: <290458@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#issuecomment-2125366258
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI doesn't exactly replicate all checks.  I'm not saying it's this PR's fault really &ndash; maybe it would be better to relax the checks.  I'm not sure why you'd need a valid `version` if you don't support that platform.
