From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: fix linkOpenSSL=false by linking libxcrypt
Date: Sun, 28 Apr 2024 14:18:24 +0000
Message-ID: <307464.c2081500218@nixpkgs.nixlore.dev>
In-Reply-To: <307464@nixpkgs.nixlore.dev>
References: <307464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307464#issuecomment-2081500218
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated to just fix `linkOpenssl=false`, and add a test covering that. Much simpler now.
