From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable sysusers by default
Date: Sun, 18 Aug 2024 20:22:33 +0000
Message-ID: <264879.c2295379496@nixpkgs.nixlore.dev>
In-Reply-To: <264879@nixpkgs.nixlore.dev>
References: <264879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264879#issuecomment-2295379496
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Irrespective of any workarounds, systemd-sysusers is not designed to create "normal" users. This PR makes this explicit.

However, there is another solution to this problem. Once https://github.com/NixOS/nixpkgs/pull/332719 is merged, you can use Userborn to manage your users without Perl.
