From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipass: fix submodule fetching
Date: Mon, 20 Nov 2023 09:30:57 +0000
Message-ID: <268557.c1818594132@nixpkgs.nixlore.dev>
In-Reply-To: <268557@nixpkgs.nixlore.dev>
References: <268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268557#issuecomment-1818594132
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I forgot a `cd $out`. Latest commit here seems to be deterministic for me! https://github.com/NixOS/nixpkgs/commit/2b17b55ef45f441ddae314dbb20d628462801e79
