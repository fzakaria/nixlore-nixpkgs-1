From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: add patches to fix parallel-os test
Date: Wed, 20 Nov 2024 14:31:39 +0000
Message-ID: <356257.c2488741310@nixpkgs.nixlore.dev>
In-Reply-To: <356257@nixpkgs.nixlore.dev>
References: <356257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356257#issuecomment-2488741310
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated to use the patch from https://github.com/nodejs/node/pull/55908 instead.

@ofborg build nodePackages_latest.nodejs
