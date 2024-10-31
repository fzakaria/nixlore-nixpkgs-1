From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ocrmypdf: 16.5.0 -> 16.6.2
Date: Thu, 31 Oct 2024 01:49:02 +0000
Message-ID: <352270.c2448853128@nixpkgs.nixlore.dev>
In-Reply-To: <352270@nixpkgs.nixlore.dev>
References: <352270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352270#issuecomment-2448853128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't support that version yet https://github.com/paperless-ngx/paperless-ngx/blob/702ab1b77aa643a508702d180efe3c19aced50ce/Pipfile#L40 but I assume they will probably soonish. Not sure if that breaks things but I could imagine it. Since paperless-ngx has an option to archive the originals, I would think the devs would disable or ignore this behavior. 

Edit: so we would want to set invalidate_digital_signatures. Lets rather wait a bit or fix it upstream then ignoring the test.
