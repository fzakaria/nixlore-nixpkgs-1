From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Tue, 18 Feb 2025 13:50:09 +0000
Message-ID: <381276.c2665776641@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2665776641
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `npm view @github/copilot-language-server` to get the tarball that can be used with `fetchurl`. [Example](https://github.com/NixOS/nixpkgs/pull/317222/commits/43ad022aa68cc014bc5cc03a1addd610e708047c#diff-9ea708dc978de622e5b56cea8737211193b89da3255dd7f717bb7c3534f921a8R7-R16).

Thanks for the tips! I just made a new commit with the wanted changes and it seems to work, but I haven't tested it extensively...
Is there a way to enable auto update with npm packages? Or is a custom update script needed, as it has been done in the example you gave me?
