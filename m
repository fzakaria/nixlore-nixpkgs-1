From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.hostPlatform.avx2Support not correctly detected
Date: Thu, 21 Nov 2024 09:28:17 +0000
Message-ID: <357766.c2490523599@nixpkgs.nixlore.dev>
In-Reply-To: <357766@nixpkgs.nixlore.dev>
References: <357766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357766#issuecomment-2490523599
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are false because the hostPlatform does not depend on the capabilities of the builder.
