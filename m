From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slumber: init at 1.0.1
Date: Thu, 02 May 2024 09:11:44 +0000
Message-ID: <308200.c2089975741@nixpkgs.nixlore.dev>
In-Reply-To: <308200@nixpkgs.nixlore.dev>
References: <308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308200#issuecomment-2089975741
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No great way to build darwin without access to a host (a few modules exist for remote builders that might get you there) - I'd say as @Aleksanaa has said, mark darwin and aarch-linux as broken and I can add PRs to add them as supported platforms if you'd like?
