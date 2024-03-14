From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 16.8.1 -> 16.9.2; nixos/gitlab: switch to sidekiq-cluster
Date: Thu, 14 Mar 2024 09:41:43 +0000
Message-ID: <287101.c1997035376@nixpkgs.nixlore.dev>
In-Reply-To: <287101@nixpkgs.nixlore.dev>
References: <287101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287101#issuecomment-1997035376
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Switch to sidekiq-cluster will raise the default number of worker threads from 10 to 20.
