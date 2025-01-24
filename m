From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Fri, 24 Jan 2025 17:15:17 +0000
Message-ID: <373785.c2613020414@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2613020414
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I tried the emulator, and noticed we missed `android-automotive-sys-img2-1.xml` in the `mkrepo.sh` file, so added it and updated the `repo.json` on the head of the above PR. I can say `desktop-head-unit` is working now, but I will wait for your reviews. After that I'll rebase and squash the branch.
