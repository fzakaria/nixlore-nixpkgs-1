From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Fri, 11 Oct 2024 03:29:30 +0000
Message-ID: <347616.c2406488929@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2406488929
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected changes in heimdal upstream between the previous "good" and the new "bad" revisions. I injected commits refs and shas into .nix definition, then rebuilt. The commit that broke the build for Nix is: https://github.com/heimdal/heimdal/commit/323d555c82f16f8ace3dce45c91cc8a2d25ea0aa
