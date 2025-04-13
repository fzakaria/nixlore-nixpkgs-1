From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: make build on Darwin; do not use vendored zlib
Date: Sun, 13 Apr 2025 14:36:41 +0000
Message-ID: <396152.c2799977901@nixpkgs.nixlore.dev>
In-Reply-To: <396152@nixpkgs.nixlore.dev>
References: <396152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396152#issuecomment-2799977901
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice! I don’t think it handles vendored zlib (simply as it doesn’t add zlib as an input). Either way I can give it some testing (hopefully later this week).
