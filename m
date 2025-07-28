From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] online-judge-verify-helper: init at 5.6.0
Date: Mon, 28 Jul 2025 01:42:38 +0000
Message-ID: <420544.c3124944424@nixpkgs.nixlore.dev>
In-Reply-To: <420544@nixpkgs.nixlore.dev>
References: <420544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420544#issuecomment-3124944424
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for adding this nice program.

I have a question: Is this program intended to be used as a library? If not, could you use `buildPythonApplication` instead and define it directly in `pkgs/by-name`? 

Thanks!
