From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: comply with RFC 0166 when generating .nix files
Date: Thu, 05 Sep 2024 16:30:38 +0000
Message-ID: <339842.c2332174164@nixpkgs.nixlore.dev>
In-Reply-To: <339842@nixpkgs.nixlore.dev>
References: <339842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339842#issuecomment-2332174164
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is a duplicate of #325053.  There are various problems with doing it this way.

I think the consensus was just to ignore nixfmt on these files for now.
