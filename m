From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl soft-reboot` doesnt work
Date: Mon, 17 Aug 2026 19:17:38 +0000
Message-ID: <341564.c5319148296@nixpkgs.nixlore.dev>
In-Reply-To: <341564@nixpkgs.nixlore.dev>
References: <341564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341564#issuecomment-5319148296
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. Ideally this wouldn't be the case: I wished it activated it during the soft-reboot, rather than right before (and without changing bootloader entries).
