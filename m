From: "NiklasVousten" <NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Sun, 22 Sep 2024 14:45:13 +0000
Message-ID: <341598.c2366822721@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2366822721
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `freeformType = settingsFormat.type;` was really helpful. This fixed the issue.

I guess a user then has to check if the service started correctly and fix the config if this failed.

It would be awesome if you could review the changes again @misuzu 

I struggled briefly with getting the `meta.doc` to work, so a short check would be nice.
