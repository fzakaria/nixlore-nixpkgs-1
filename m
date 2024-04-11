From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: periodic timers that for machines that are often suspended?
Date: Thu, 11 Apr 2024 15:40:12 +0000
Message-ID: <303322.c2049988499@nixpkgs.nixlore.dev>
In-Reply-To: <303322@nixpkgs.nixlore.dev>
References: <303322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303322#issuecomment-2049988499
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be resolved easily by configuring the timer with `Persistent = true`. We can add an option to the Borg job to enable that a la `system.autoUpgrade.persistent`.
