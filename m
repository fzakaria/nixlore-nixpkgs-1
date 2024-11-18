From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beatsabermodmanager: add desktop files
Date: Mon, 18 Nov 2024 12:10:09 +0000
Message-ID: <345883.c2482863006@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883#issuecomment-2482863006
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should watch out for #339370 as they remove the top-level `rec`, which breaks evaluation for this PR. I'm not sure they conflict, so if the other one gets merged before this on it might break.
