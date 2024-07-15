From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwayland 5.15.14
Date: Mon, 15 Jul 2024 16:02:33 +0000
Message-ID: <327403.c2228859065@nixpkgs.nixlore.dev>
In-Reply-To: <327403@nixpkgs.nixlore.dev>
References: <327403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327403#issuecomment-2228859065
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwayland should not be built on Darwin, whatever package is doing that needs to be fixed.
