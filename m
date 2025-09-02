From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: 1.26.5 -> 1.28.2
Date: Tue, 02 Sep 2025 20:44:14 +0000
Message-ID: <424072.c3246736575@nixpkgs.nixlore.dev>
In-Reply-To: <424072@nixpkgs.nixlore.dev>
References: <424072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424072#issuecomment-3246736575
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I can reproduce the hash mismatch. This is a known issue; the hash seems to change from time to time for no obvious reason. I can update the hash in this pull request, but the root cause should probably be addressed.
