From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Wed, 12 Feb 2025 17:00:43 +0000
Message-ID: <380196.c2654331165@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2654331165
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Genuine question, is there a non obvious place that tracks commits moving through the process of being merged or is it just wait for it to be present in the git logs?

Needs to succeed: https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents
Needs to complete: https://hydra.nixos.org/jobset/nixos/trunk-combined
Channels are updated after both conditions are met
