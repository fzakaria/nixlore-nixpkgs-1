From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Tue, 18 Jun 2024 15:27:03 +0000
Message-ID: <318540.c2176382918@nixpkgs.nixlore.dev>
In-Reply-To: <318540@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#issuecomment-2176382918
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took some time to take a look at other prometheus init's and https://nix.dev/guides/best-practices was recommended to be followed. (https://github.com/NixOS/nixpkgs/pull/311908#discussion_r1613283891)  
So doing a slight refactor to remove ``with lib;`` and other ``with``'s

Not all removed but it is far more descriptive now
