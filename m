From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Mon, 07 Apr 2025 08:04:47 +0000
Message-ID: <395174.c2782377829@nixpkgs.nixlore.dev>
In-Reply-To: <395174@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174#issuecomment-2782377829
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ive made the changes so it should work, but idk im still getting that same error @harvidsen

Aah, I'm sorry my comment was inaccurate, the proper attribute is `pythonRelaxDeps`. And, adding "wrong" attributes just sets environment variables that aren't used by the bulder, so you won't realize the error.
