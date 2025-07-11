From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima, lima-additional-guestagents: 1.1.1 -> 1.2.0
Date: Fri, 11 Jul 2025 07:38:30 +0000
Message-ID: <423960.c3061050564@nixpkgs.nixlore.dev>
In-Reply-To: <423960@nixpkgs.nixlore.dev>
References: <423960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423960#issuecomment-3061050564
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed on GitHub Actions macOS runners with Nix 2.30.0. Downgrading Nix to version 2.29.1 fixed the issue. I'm unsure how to handle this problem within nixpkgs.
However, I can confirm this is not related to the Lima 1.2.0 problem, as it can be reproduced with version 1.1.1 as well.
