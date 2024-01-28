From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.4.1 -> 0.5.0
Date: Sun, 28 Jan 2024 21:59:52 +0000
Message-ID: <284139.c1913735153@nixpkgs.nixlore.dev>
In-Reply-To: <284139@nixpkgs.nixlore.dev>
References: <284139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284139#issuecomment-1913735153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I was able to replicate the issue with `libsixel`. However, this bug was already present in the previous release.
This means that this update does not bring any regression on that part.

I marked the package as `broken` on darwin.
