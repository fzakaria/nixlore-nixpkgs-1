From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.mealie: Unstable mealie fails to start up with alembic path missing
Date: Fri, 28 Feb 2025 07:44:11 +0000
Message-ID: <385271.c2689953150@nixpkgs.nixlore.dev>
In-Reply-To: <385271@nixpkgs.nixlore.dev>
References: <385271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385271#issuecomment-2689953150
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because of https://github.com/NixOS/nixpkgs/pull/382604/commits/1feaad04030d5dcd4ccad5376a95faf7ac4f87b9#diff-0e5339b1f703666cc9fa23c19414240cac7eb3a1555fafce266abacd6194699eL105, they changed it to https://github.com/mealie-recipes/mealie/commit/a6cbf1308e36a91ce67a2af354b6f005ddb095fc#diff-241663d8ec2a6b8e490e55530d0c040ef2e612182a75c5ffb2802769aad07b18R25 but it should have been removed from the package

@xanderio Did you test your PR #382604 before merging it ? (even if I didn't approve)
Could you fix this and ensure the changes you made didn't break anything else, please
