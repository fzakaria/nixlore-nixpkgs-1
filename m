From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Tue, 27 Feb 2024 04:44:42 +0000
Message-ID: <282377.c1965777049@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1965777049
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can keep doing that, we're not backporting this to stable.

I don't see how it's possible, I don't see a way to get the files out of the new setting and put them back into the old. In any case it turns out I have to break stable compatibility anyway so whatever. Would have been nice to be more careful; I could have reviewed more thoroughly too.

This probably needs at least a release notes mention describing how to migrate.
