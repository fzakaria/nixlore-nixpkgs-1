From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: actually fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Mon, 01 Apr 2024 14:30:14 +0000
Message-ID: <295012.c2029848247@nixpkgs.nixlore.dev>
In-Reply-To: <295012@nixpkgs.nixlore.dev>
References: <295012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295012#issuecomment-2029848247
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this regressed again on staging-next somehow (2f73b699a30bd1f976d55ee2c22176de288a9486).

`knot-resolver` tests are not able to find `http.request` lua module, so its build fails. Could you maybe take a look?
