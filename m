From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: remove obsolete protobuf and openssl
Date: Sun, 19 Apr 2026 07:37:40 +0000
Message-ID: <371453.c4275436969@nixpkgs.nixlore.dev>
In-Reply-To: <371453@nixpkgs.nixlore.dev>
References: <371453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371453#issuecomment-4275436969
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the package went to vendor everything from bazel registry, including openssl and protoc. So I think this PR is good to go. However conflicts need to be solved again, and atm the build is failing from other problems now...
