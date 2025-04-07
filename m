From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:43:26 +0000
Message-ID: <375846.r2746184054@nixpkgs.nixlore.dev>
In-Reply-To: <375846@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#pullrequestreview-2746184054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should delete the none file based password and secret options just to make sure no one is using the module insecurely. In the tests we could than use pkgs.writeText

I am having a hard time reviewing this because I don't know the software at all 😓
