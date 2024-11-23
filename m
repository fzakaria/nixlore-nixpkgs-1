From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Sat, 23 Nov 2024 16:46:29 +0000
Message-ID: <357830.c2495536628@nixpkgs.nixlore.dev>
In-Reply-To: <357830@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#issuecomment-2495536628
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the main changes from the recent squash:

- Remove `debug` option and use `settings.app.debug` instead.
- Add `secretsFile` option and handle starting service with secrets.
- Add `settings.smtp` and `settings.storage.type` settings.
- Assert that `settings.smtp.{username,password}` are set in `secretsFile`.
- Assert that `settings.storage.root` is in `dataDir`.

Please let me know if there is anything else that should be improved :)
