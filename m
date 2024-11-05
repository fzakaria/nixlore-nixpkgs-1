From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: include configure.xml (#353169)
Date: Tue, 05 Nov 2024 14:43:42 +0000
Message-ID: <353842.c2457363374@nixpkgs.nixlore.dev>
In-Reply-To: <353842@nixpkgs.nixlore.dev>
References: <353842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353842#issuecomment-2457363374
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bloxx12 wrote:
> I think it'd be a good idea to comment this part of the code briefly though.

I've added some comments and updated the PR.

> It is hard-coded into several files in the source and hasn't changed in several years.

The hardcoded paths in the source are generated from the `configure` file.
We could parameterise the derivation to accept the depth and HDRI support, pass them on to `configure`, and then determine the path appropriately, however I think that should be a separate PR.
