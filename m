From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sat, 04 Nov 2023 23:10:30 +0000
Message-ID: <264071.c1793576947@nixpkgs.nixlore.dev>
In-Reply-To: <264071@nixpkgs.nixlore.dev>
References: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071#issuecomment-1793576947
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it does look like a sandboxing issue of the systemd unit: I commented out most of the protection settings which fixed things, going to narrow down which is the culprit

(No idea why those would break all of a sudden, but maybe a kernel update changed something idk)
