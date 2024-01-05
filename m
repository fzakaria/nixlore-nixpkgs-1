From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.8.4 -> 2.9.1
Date: Fri, 05 Jan 2024 22:11:00 +0000
Message-ID: <278594.c1879314989@nixpkgs.nixlore.dev>
In-Reply-To: <278594@nixpkgs.nixlore.dev>
References: <278594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278594#issuecomment-1879314989
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good - one point I'll make though is that with the `useQuicTls` version not being built by anything by default, I wouldn't be too surprised if it accidentally gets broken by someone who updates/bumps this without checking that still works.
