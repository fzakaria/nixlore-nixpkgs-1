From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: init at 23.1.0
Date: Fri, 01 Nov 2024 10:56:00 +0000
Message-ID: <349046.c2451689894@nixpkgs.nixlore.dev>
In-Reply-To: <349046@nixpkgs.nixlore.dev>
References: <349046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349046#issuecomment-2451689894
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be inconsistent with the other Node.js packages. @NixOS/nixpkgs-vet, please advise.

For the future, check out https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions. It would be best to refactor how nodejs versions are declared in a style recommended there
