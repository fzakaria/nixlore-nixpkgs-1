From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Tue, 25 Jun 2024 19:45:06 +0000
Message-ID: <269042.c2189842122@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-2189842122
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuck at figuring out why the [polyfill](https://github.com/JCWasmx86/mesonlsp/blob/v4.2.2/src/polyfill/polyfill.hpp) for the `std::format` function is not picked up on Darwin...
