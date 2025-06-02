From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 18:07:53 +0000
Message-ID: <394068.c2931864825@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2931864825
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe every parent dir needs to be readable as well... not sure
So if thats the case, maybe but your cert into some world readable dir and symlink it into your original location. (Esentially inverting your current symlink setup)
