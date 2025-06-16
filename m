From: "hunner" <hunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Mon, 16 Jun 2025 14:08:44 +0000
Message-ID: <272907.c2976811739@nixpkgs.nixlore.dev>
In-Reply-To: <272907@nixpkgs.nixlore.dev>
References: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907#issuecomment-2976811739
X-GitHub-Login: hunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appeared for me after moving from 24.11 to 25.05. The solution from @Saghetti0 worked. `/var/spool/cups` was empty, and I unfortunately didn't preserve the contents of `/var/lib/cups` for debugging.
