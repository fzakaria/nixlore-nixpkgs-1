From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add option to inhibit going to sleep
Date: Tue, 30 Jul 2024 18:32:02 +0000
Message-ID: <296691.r2208398063@nixpkgs.nixlore.dev>
In-Reply-To: <296691@nixpkgs.nixlore.dev>
References: <296691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296691#pullrequestreview-2208398063
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah I see, this is a misunderstanding then.

The error line comes from `resticCmd snapshot` (which is intended) and just happens to be the last line the VM test prints. 

Makes sense to me now!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
