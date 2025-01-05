From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use lib.fix for referencing self
Date: Sun, 05 Jan 2025 19:10:10 +0000
Message-ID: <371219.c2571722836@nixpkgs.nixlore.dev>
In-Reply-To: <371219@nixpkgs.nixlore.dev>
References: <371219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371219#issuecomment-2571722836
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like the `.override` interface was required on the inner stdenv as well
