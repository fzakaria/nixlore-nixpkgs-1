From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject` using wrong PHP package?
Date: Tue, 17 Oct 2023 09:14:35 +0000
Message-ID: <261500.c1766006938@nixpkgs.nixlore.dev>
In-Reply-To: <261500@nixpkgs.nixlore.dev>
References: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500#issuecomment-1766006938
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a very good solution indeed. Good catch!

Do you mind sending a pull-request to fix this in `build-composer-project.nix`, `build-composer-repository.nix` and in the hooks ?
