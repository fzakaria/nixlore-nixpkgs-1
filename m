From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.crc32c: 2.4 -> 2.7.1
Date: Mon, 27 Jan 2025 15:34:48 +0000
Message-ID: <376816.c2616087582@nixpkgs.nixlore.dev>
In-Reply-To: <376816@nixpkgs.nixlore.dev>
References: <376816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376816#issuecomment-2616087582
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The four breakages python313Packages.{finetuning-scheduler,kafka-python-ng}{,.dist} already don't build upstream due to python 3.13 issues.
