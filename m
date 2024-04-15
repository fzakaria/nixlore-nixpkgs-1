From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Mon, 15 Apr 2024 14:19:18 +0000
Message-ID: <302300.c2056977582@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2056977582
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see https://bugs.archlinux.org/task/78892 from the Archlinux folks, some numbers are in there and compare xz. I understood this PR as a way to avoid the xz dependency, due to the recent events.

zstd has the (security?) advantage of being maintained by a large company.
