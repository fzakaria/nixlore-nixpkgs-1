From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Thu, 13 Mar 2025 09:15:26 +0000
Message-ID: <389272.r2681095667@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#pullrequestreview-2681095667
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you migrate limine package to finalAttrs? Using let binding helps in the short run, but is harmful when overriding the package.
