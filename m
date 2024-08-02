From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Fri, 02 Aug 2024 04:59:54 +0000
Message-ID: <331491.c2264556464@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2264556464
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the platfrom is darwin we should fetch url then with 7z extract and move the .app folder
