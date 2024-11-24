From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clash-rs: 0.7.0 -> 0.7.1
Date: Sun, 24 Nov 2024 10:07:32 +0000
Message-ID: <357672.c2495917726@nixpkgs.nixlore.dev>
In-Reply-To: <357672@nixpkgs.nixlore.dev>
References: <357672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357672#issuecomment-2495917726
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustPlatform.fetchCargoVendor` isn't backported, so no.
