From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squid: 6.13 -> 7.0.1
Date: Tue, 09 Sep 2025 00:16:43 +0000
Message-ID: <384972.c3268422652@nixpkgs.nixlore.dev>
In-Reply-To: <384972@nixpkgs.nixlore.dev>
References: <384972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384972#issuecomment-3268422652
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the late follow-up, work has kept me busy with other tasks, the update in #440445 restores `security_file_certgen` as part of the libexec output. You will likely see the update in the next days/weeks when this part of master is merged into unstable. 

This update will also likely be included in 25.11 and/or could (if the maintainer approves) be backported to 25.05.
