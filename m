From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-sdk_15: init at 15.0
Date: Fri, 11 Oct 2024 12:49:02 +0000
Message-ID: <347862.c2407346572@nixpkgs.nixlore.dev>
In-Reply-To: <347862@nixpkgs.nixlore.dev>
References: <347862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347862#issuecomment-2407346572
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation will also cover `regenerate-lockfile.sh` and `lock-sdk-deps.sh`. The latter is all that’s really needed for adding an SDK. The former is useful for regenerating `apple-oss-lockfile.json` from scratch.
