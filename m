From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Mar 2025 11:55:44 +0000
Message-ID: <287923.c2761152592@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2761152592
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been testing this for a couple of weeks now. The configuration system (ini) is usable and adequate. Only one note: I prefer using the format that's the same as at the config files, i.e. `'Namespace\\Key' = ...` instead of doing the nesting `Namespace = { Key = ... }`. It works like a charm.
