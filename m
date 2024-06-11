From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-dart: add passthru.updateScript
Date: Tue, 11 Jun 2024 23:17:49 +0000
Message-ID: <282445.c2161756424@nixpkgs.nixlore.dev>
In-Reply-To: <282445@nixpkgs.nixlore.dev>
References: <282445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282445#issuecomment-2161756424
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since seen more instances of the prior way, which i now prefer over the current proposal since it does not assume a `.git` directory is configured. I don't think r-ryantm neccesarily has `.git`.

Please revert
