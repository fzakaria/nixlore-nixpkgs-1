From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2024-08-20 -> 2024-08-21; nixos/hydra: use configured compression in hydra-compress-logs service
Date: Thu, 08 Aug 2024 19:14:57 +0000
Message-ID: <333212.c2276492442@nixpkgs.nixlore.dev>
In-Reply-To: <333212@nixpkgs.nixlore.dev>
References: <333212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333212#issuecomment-2276492442
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nxios -> nixos in commit message

If I understand correctly, mtime +3h only compresses logs _older_ than 3h, not _newer_. Source: https://stackoverflow.com/questions/25599094/explaining-the-find-mtime-command#25599430

Maybe there were some races in the past that prompted adding mtime?
