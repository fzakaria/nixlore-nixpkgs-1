From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Sun, 05 May 2024 23:38:35 +0000
Message-ID: <303905.c2094998989@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2094998989
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how there could be breaking change for any other package than `appflowy` because no package depends on `appflowy` I think and I believe `appflowy` did not change any of their database formats between those versions.
