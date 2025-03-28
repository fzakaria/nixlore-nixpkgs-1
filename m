From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Fri, 28 Mar 2025 07:43:38 +0000
Message-ID: <392957.c2760460515@nixpkgs.nixlore.dev>
In-Reply-To: <392957@nixpkgs.nixlore.dev>
References: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957#issuecomment-2760460515
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm not sure this PR is a good idea.
Because you can easily use custom packages on nixos.
This PR involves a lot of backporting for an app.
But I can confirm that the latest version is functional on Nixos 24.11.
@GaetanLepage can you check this PR ?

Best Regards
