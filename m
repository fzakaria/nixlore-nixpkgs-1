From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Fri, 08 Mar 2024 12:56:12 +0000
Message-ID: <284010.c1985649694@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1985649694
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, focus on this PR, if the derivation is about compile Zed from source, why talk about the bundle .app of the official distribution?, then for Mac better to create a derivation that only download the official .app bundle and patch the executables right?

My main idea was to match upstream behaviour insofar as that makes sense. They also just added some linux packaging code which looks straightforward enough to imitate in Nix: https://github.com/zed-industries/zed/pull/9058/files
