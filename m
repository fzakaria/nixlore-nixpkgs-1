From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildFlutterApplication: prevent conflicting app directories
Date: Mon, 30 Sep 2024 07:55:16 +0000
Message-ID: <345404.r2336673223@nixpkgs.nixlore.dev>
In-Reply-To: <345404@nixpkgs.nixlore.dev>
References: <345404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345404#pullrequestreview-2336673223
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

intiface-central needs `extraWrapProgramArgs` to be changed to `"--chdir $out/app/$name"` for this change to work, haven't tested any of the other packages
