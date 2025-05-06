From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camilladsp: init at 3.0.1
Date: Tue, 06 May 2025 20:28:10 +0000
Message-ID: <403234.c2855888328@nixpkgs.nixlore.dev>
In-Reply-To: <403234@nixpkgs.nixlore.dev>
References: <403234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403234#issuecomment-2855888328
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion here, I didn't mean to remove support for building this on darwin, only the `darwin.apple_sdk.frameworks` build inputs shouldn't be needed anymore (see #398707). Have you tried building this package on darwin before removing those build inputs here?
