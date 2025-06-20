From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Fri, 20 Jun 2025 15:40:30 +0000
Message-ID: <418230.c2992096094@nixpkgs.nixlore.dev>
In-Reply-To: <418230@nixpkgs.nixlore.dev>
References: <418230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418230#issuecomment-2992096094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to a draft since many dependent packages fail to build due to `pygls` failing to build. Currently updated to `pygls` version 2.0.0a4 - just for testing (I'm aware it is considered alpha), and still many packages are not ready for `pygls` version 2. Example:

- https://github.com/Freed-Wu/autotools-language-server/issues/18
