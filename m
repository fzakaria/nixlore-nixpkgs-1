From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: drop wanted by if socket does not exist
Date: Sat, 17 May 2025 17:51:58 +0000
Message-ID: <407696.r2848362780@nixpkgs.nixlore.dev>
In-Reply-To: <407696@nixpkgs.nixlore.dev>
References: <407696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407696#pullrequestreview-2848362780
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @arianvp. We're not really saving anything by disabling the units. It's better to just let the Condition logic do the work.
