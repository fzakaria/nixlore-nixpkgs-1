From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.8.1 -> 16.9.2; nixos/gitlab: switch to sidekiq-cluster
Date: Thu, 08 Feb 2024 11:38:22 +0000
Message-ID: <287101.c1933914030@nixpkgs.nixlore.dev>
In-Reply-To: <287101@nixpkgs.nixlore.dev>
References: <287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287101#issuecomment-1933914030
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like this breaks the sidekiq service somehow. fails for ofborg and me locally, as well.

not sure why it would, the diff looks alright to me.

edit: well, they do vendor sidekiq now. so maybe it's something around that.
