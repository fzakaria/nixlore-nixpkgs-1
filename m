From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Full is broken on macOS
Date: Thu, 15 Feb 2024 21:46:23 +0000
Message-ID: <289113.c1947391229@nixpkgs.nixlore.dev>
In-Reply-To: <289113@nixpkgs.nixlore.dev>
References: <289113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289113#issuecomment-1947391229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has always been that way, only now the assertion is more verbose. There is no point in using the `full` variant, since it gives you nothing that is supported on darwin anyway.
