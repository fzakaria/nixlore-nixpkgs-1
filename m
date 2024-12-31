From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 31 Dec 2024 20:24:47 +0000
Message-ID: <355847.c2566697049@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2566697049
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some PRs eval "processing" seems to get failed, which fails subsequent Tag job.

Example: https://github.com/NixOS/nixpkgs/actions/runs/12563389748/job/35025265089?pr=369760 (https://github.com/NixOS/nixpkgs/pull/369760)
