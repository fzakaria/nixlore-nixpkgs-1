From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] massdns: init at version 1.1.0
Date: Tue, 04 Jun 2024 10:01:48 +0000
Message-ID: <317046.c2147128483@nixpkgs.nixlore.dev>
In-Reply-To: <317046@nixpkgs.nixlore.dev>
References: <317046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317046#issuecomment-2147128483
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last push should fix Darwin build, and makes `massdns --version` output the correct version (also removing the warning about `git` not being found during building).
