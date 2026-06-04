From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci: eval/tag action does not find maintainers when the main package file is not modified
Date: Thu, 04 Jun 2026 03:07:26 +0000
Message-ID: <410720.c4618591667@nixpkgs.nixlore.dev>
In-Reply-To: <410720@nixpkgs.nixlore.dev>
References: <410720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410720#issuecomment-4618591667
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/by-name` fixes this. We need to make it possible to have more packages in a by-name directory, and work is ongoing on that front. But we really can't always know which files map to which packages outside of a by-name directory, and this is especially true for non-main package files.
