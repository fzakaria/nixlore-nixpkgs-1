From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update-python-libraries: migrate git revs to tag
Date: Tue, 24 Dec 2024 10:43:11 +0000
Message-ID: <362222.c2560974037@nixpkgs.nixlore.dev>
In-Reply-To: <362222@nixpkgs.nixlore.dev>
References: <362222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362222#issuecomment-2560974037
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps what I wrote was also ambiguous or maybe we're just talking past each other: nixpkgs-update doesn't depend on src for meta. The issue is that sometimes the migration of a python package from rev to tag is incomplete.
