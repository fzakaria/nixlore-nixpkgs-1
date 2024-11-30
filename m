From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jprofiler: 13.0.6 -> 14.0.5
Date: Sat, 30 Nov 2024 07:06:01 +0000
Message-ID: <360246.c2508865050@nixpkgs.nixlore.dev>
In-Reply-To: <360246@nixpkgs.nixlore.dev>
References: <360246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360246#issuecomment-2508865050
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to split this up in multiple commits. One for formatting, one for the with lib and one for the update.

Also the current maintainer doesn't want to be one anymore (https://github.com/NixOS/nixpkgs/issues/360220#issuecomment-2508681048).
Can you also add a commit removing them?

Feel free to add a commit making yourself maintainer if you want
