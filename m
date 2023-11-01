From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden
Date: Wed, 01 Nov 2023 12:01:31 +0000
Message-ID: <264793.c1788837543@nixpkgs.nixlore.dev>
In-Reply-To: <264793@nixpkgs.nixlore.dev>
References: <264793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264793#issuecomment-1788837543
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure is due to: `Electron version 24.8.6 is EOL` (since #262556)

The error message itself gives some guidance on how to proceed.
