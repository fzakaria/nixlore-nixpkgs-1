From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:11:58 +0000
Message-ID: <361450.c2515457134@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2515457134
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure, I think it'd require testing honestly. To me it doesn't make sense to distribute a nuget package that people will use the SDK to install and make it self-contained, but technically there's nothing preventing it from happening in practice.

I guess I was thinking about things like crossgen2, ilc, etc.

We do have the 'override' mechanism now, so maybe we could be smarter about how we patch packages.
