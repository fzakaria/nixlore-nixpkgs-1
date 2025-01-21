From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: customize data directory
Date: Tue, 21 Jan 2025 13:45:11 +0000
Message-ID: <350617.c2604779861@nixpkgs.nixlore.dev>
In-Reply-To: <350617@nixpkgs.nixlore.dev>
References: <350617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350617#issuecomment-2604779861
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, this should have included an assertion that the provided value is an absolute path, and a changelog entry.
Check out #375539 for a different approach, where I restore the old behaviour whilst also allowing a fully customized data directory.
