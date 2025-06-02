From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Release_schedule?=
Date: Mon, 02 Jun 2025 08:24:19 +0000
Message-ID: <390768.c2929395829@nixpkgs.nixlore.dev>
In-Reply-To: <390768@nixpkgs.nixlore.dev>
References: <390768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390768#issuecomment-2929395829
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this issue is the correct place to bring it up, but I think the way the breaking change unfreeze is not made is not ideal: there's a window for mass-rebuild non-breaking changes are landing on `staging` but cannot be backported (because the release staging branches do not exist yet), you can't even label them (the label also do not exist). I'd like to suggest that we either unfreeze breaking changes on all branches at once (and `staging` would become `staging-XX.XX`, `staging-next` `staging-next-XX.XX`), or that the staging release branches are created as soon as the breaking change unfreeze happens.
