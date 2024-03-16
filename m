From: "advert665" <advert665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: fix AMD segfault
Date: Sat, 16 Mar 2024 23:20:20 +0000
Message-ID: <295103.c2002179479@nixpkgs.nixlore.dev>
In-Reply-To: <295103@nixpkgs.nixlore.dev>
References: <295103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295103#issuecomment-2002179479
X-GitHub-Login: advert665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to cause another related error in the boot sequence `rasdaemon[872]: Can't get traces from ras:memory_failure_event` (also reported by systemctl status). However, as with the bug this fixes, starting and stopping the service fixes the issue. So there seems to be some other issue going on here. This may be a different issue, but seems to have emerged after this fix.
