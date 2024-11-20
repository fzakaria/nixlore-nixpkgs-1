From: "elsbrock" <elsbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Wed, 20 Nov 2024 18:25:18 +0000
Message-ID: <355377.c2489277092@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2489277092
X-GitHub-Login: elsbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it needs to be set in the package definition during build. Builds are isolated from your env.
