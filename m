From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 17:35:01 +0000
Message-ID: <356578.r2443286155@nixpkgs.nixlore.dev>
In-Reply-To: <356578@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#pullrequestreview-2443286155
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably use `lib.sourceTypes.binaryNativeCode` for its `meta.sourceProvenance`.
