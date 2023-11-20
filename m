From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-mail: 5.1.8 -> 5.2.2
Date: Mon, 20 Nov 2023 03:17:12 +0000
Message-ID: <268615.c1818163503@nixpkgs.nixlore.dev>
In-Reply-To: <268615@nixpkgs.nixlore.dev>
References: <268615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268615#issuecomment-1818163503
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting to staging-23.11 makes no sense for a rebuild count this low. `release-23.05` is not yet branched and if it hits master before tomorrow 7pm UTC it will be included in release-23.05.

Always reference a changelog between the two versions on updates. This helps notice relevant changes, especially when you want backporting to be considered.

Please send the update to ipu6-drivers in a separate PR. It is likely that other parts of that ecosystem require updates as well.
